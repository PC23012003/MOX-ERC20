# pragma version ^0.4.0
'''
@license MIT
@title snekmate
@author You!
@notice This is my ERC token!!
'''

# ------------------------------------------------------------------
#                             IMPORTS
# ------------------------------------------------------------------


from ethereum.ercs import IERC20
implements: IERC20

from lib.pypi.snekmate.auth import ownable as ow
from lib.pypi.snekmate.tokens import erc20
# from eth_utils import as_wei_value

exports: erc20.__interface__

initializes: ow
initializes: erc20[ownable := ow]

# ------------------------------------------------------------------
#                         STATE VARIABLES
# ------------------------------------------------------------------


NAME: constant(String[25]) = "snek_token"
SYMBOL: constant(String[5]) = "SNEK"
DECIMALS: constant(uint8) = 18
EIP712_VERSION: constant(String[20]) = "1"

# ------------------------------------------------------------------
#                            FUNCTIONS
# ------------------------------------------------------------------

@deploy
def __init__(intial_supply: uint256):
    ow.__init__()
    erc20.__init__(NAME, SYMBOL, DECIMALS, NAME, EIP712_VERSION)
    erc20._mint(msg.sender, intial_supply)

# ------------------------------------------------------------------
#                            FUNCTIONS
# ------------------------------------------------------------------

@external
def super_mint():
    # we forget to update the total supply
    # self.totalSupply += amount
    amount: uint256  = 100 * 10**18
    erc20.totalSupply = erc20.totalSupply + amount 
    erc20.balanceOf[msg.sender] = erc20.balanceOf[msg.sender] + amount
    log IERC20.Transfer(empty(address), msg.sender, amount)