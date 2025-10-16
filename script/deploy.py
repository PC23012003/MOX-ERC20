from contracts import snek_token
from eth_utils import to_wei
from moccasin.boa_tools import VyperContract

INTIAL_SUPPLY = to_wei(1000, "ether")

def deploy() -> VyperContract:
    snek_contract = snek_token.deploy(INTIAL_SUPPLY)
    print(f"Deployed to {snek_contract.address}")
    return snek_contract

def moccasin_main() -> VyperContract:
    return deploy()