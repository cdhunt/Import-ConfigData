@{
    Title  = 'mixed'
    Count  = 3
    Empty  = @()
    Single = @('x')
    Nested = @(@(1, 2), @(, 3))
    plan   = @(
        @{
            label   = 'web'
            ips     = @('16')
            headers = @{ Server = 'gws' }
        }
        @{ label = 'api' }
    )
    IPs    = @{
        'BASEIP'  = @('10.0.0.')
        '^(\d+)$' = @('BASEIP$1', '*')
    }
    Outer  = @{ Inner = @{ Value = $true } }
}
