from script.deploy import deploy
from script.deploy import INTIAL_SUPPLY
import boa

RANDOM_USER = boa.env.generate_address("random_user")

def test_token_supply():
    snek_token = deploy()
    assert snek_token.totalSupply() == INTIAL_SUPPLY

def test_token_emit_events():
    snek_token = deploy()
    with boa.env.prank(snek_token.owner()):
        snek_token.transfer(RANDOM_USER, INTIAL_SUPPLY)
        logs = snek_token.get_logs() #This returns little arrays of logs
        # breakpoint()
        log_owner = logs[0].sender
        assert log_owner == snek_token.owner()
    assert snek_token.balanceOf(RANDOM_USER) == INTIAL_SUPPLY