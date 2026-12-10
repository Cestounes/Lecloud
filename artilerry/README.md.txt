## Make sure to create un fake user dans mongodb avant de commencer
utilisers ces credentials :
{
    "username": "adam"
    "password": "test1234"
}

## Make sure artilerry is install
`npm i -g artillery`

## Make sure to modify to fix our domain
`target: "https://lestounes.YOUR_DOMAIN"`

## Run script to run load test through our server and save the output in a json
`artillery run lestounes-load-test.yml --output lecloud-results.json`