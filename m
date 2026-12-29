Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565089;
	b=Zf5tBoKm5vpsXUIODXnMP7DosmL+2P/gN9IQ3J8f1QgNvCKF0WooKJzib/AHDK4uQO5y
	 Hsa8k+Z57O13rwZzsD4EJIIHqpM1qCN5IxYue9Uhl5F88AdSoWgfgz0KvokVp8uz+zfzJ
	 FGmgZcpJNS8wXrCz3B5JYBIWWa5GhktR0/NyksGts6y8swZd4u23vgN37Us1Fp67q7WPX
	 /orW8bB8ndrx5+dkd1fPcv9+8pyT784U8MhvU6ymlb1AhcrnQ1QzcIMbvBv0IdU9vK877
	 ZUiCvjz6YBqPA2c6Y/Ov4/FMrBCGCZviQWH4JN953q8YN6t2LvEtbJKgJhLN7GMH6Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565089;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
	b=2VxCAwV7U5HzUW+aMPav9bSR4sJq1vhWEMpaIyrkuNtN5sJE0VV8uk7umjqUccUQS7R1
	 Qms8jzo1Pb6JBI2s0qCha4qEI62FUQFEjaVqOGN4C0u6Sw2Fx76iW0tyIxiaNmamvTEjL
	 aLHgilZb2gmWioNSC5LUlDzuGMobW4CLGViDgsGJ/PaUlIslWUt1A2YAKXcZJiilxav6o
	 1+BC1ZQ5vGK3irx5VONRHqSoxHI2CtQj5Ys+d/0OvtoEvU6yvNkd99Ri3a6k1ay73+jwJ
	 GlkG0tsM+wj3ys168vyl9pnT/fXZ+NPkjOSCLQJNEDru1rz9LLtIfEdSV3JGv9ASNRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GKR+DlbC;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33337606A685
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33337606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GKR+DlbC
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2306792a91.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:24:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565088; x=1799169888;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=gOqx4n6DbrX/ef5YalOfCVZ5PQhBH9hxSQ5lc+z05l7bT7gv0UOabKZVJg/1VTFGzX
         cZzhLcZ9GPnH5p+jIxkMmIaC5dKsCiX3tw7u6yART552IYGu487uPOszW+qRBFhUv15/
         BCpasBo3vM4e18dgWLeqDktkwJGVcVeJiffkij3fCYdPhkx81fDFymYfm0lJcc52GmC/
         NZ3ALJRyTG36qu1O+hDjbcIgK+U1s64c0X8FQfX0ZQ+bE1tnVLsVx4u7ONOzDHjOIQ9/
         rMEs0dNovli8PHeyTLVnDztahDr1TfxEklfLEltSDxY8i+6DmvtfDaRqXHAWu/UDfPe8
         Rxwg==
X-Forwarded-Encrypted: i=1; AL+hErG+nvpQb2/429+6lkqpH4xKmmv4g29shRZbLlTWESB7a3RZP2JYdcfGMclFRccGEx3eLx6CQU2NRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH27y8eCx342/mZpSA4jBR0EjJlm3qq/1mnqxXQ9xt92scj2OO4
	IT9iKLWMYK9j7gYm+FVY3Ls6BSpGy+eKqR2dEWy8ZLpc6hyu78bmfKG+1/ZITKPxN/U5vX3mzp6
	omQUpOuHw3hTik7IqSqFj9L7FntRajabTO/M5wNkK7VKygarrh1R0xeP5RirULitY8OxGheQNjL
	3BuYXXWgKqbaQdBbYyZhbg9Rc0NHxviXbLw95VdbBBsbR/ZnyWWEu4ZYgZeyaIE0tJUC7RSeQ8i
	AkVuJzDv0ncAGopjAU=
X-Gm-Gg: AZFdTZcuMzJn1M24nW8NEJKidF3e69dqJqKUoQzENnqkAu2A/b+EMcPrA8o1htfJ/h/
	i6NX/dyJmi66Aexo/Dc9NjFRsSxcrxb/3+hVr8CX3oxKbvZXVSKP04XchsKeD12z5V+Pw0Ub1MY
	i7USIyy3PyK/YhvDsDbGJZRH1v7ddmbKA24KCSKYybZVp6OyUHY5WNR9XFD4Rjs7m+vjrgXzD8P
	/lOa1EDLHe9+CKVkodfCLDAdMIyrPbKA/SsqsxK8reF8AAZhTlWmPckUv9JkWVpElJXM9YDLzHc
	nx9DL43TjC0ur93lvZkTgy9eDex28uDwFwg8ju3XxtYWMR034PlYcny0vy3lJY4UMI510kfG3td
	10fInp2q0NVWWB7zrxDOSVE+hdZs3WuvwncrXgd9Ms/jwJh5TpBU+aeMmgz22xj+9y2JZ228X7+
	LAygabRw3JOo21WtKbAixW+E6V6zKYIX5pN08fTJut+TGZq88RpDOAaA==
X-Received: by 2002:a17:90b:3ecd:b0:3b9:7f98:ba1d with SMTP id 98e67ed59e1d1-3bbbbbce0b9mr16047358a91.61.1798565088462;
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c4275ddbsm10977505a91.2.2026.12.29.09.24.48
        for <linux-pm@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso9327071eec.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565086; x=1799169886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=GKR+DlbCNvSNSXFi1OMi+WswKuZ12AlyKHgsJsBMhVWEnmle2ntx4hwSw86QvwM+8q
         rq3h2QrVmWErKLCIEttTw9ZqhzP8VNx3ORqFXGrf+msuoRSB/qAToqUEZED/vmDRje21
         wqQKpzPSVgUb+aqC2+KluK/Zu3bm51fZD3AXg=
X-Forwarded-Encrypted: i=1; AL+hErGIR9y915EcjRpZmh0q5G3tDW0F+uDVOpcoSz8REK65T5Zrt7XoLZEAGoD6Vu8/zYHZ+3O9WbetOQ==@vger.kernel.org
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032216c88.0.1798565086529;
        Tue, 29 Dec 2026 09:24:46 -0800 (PST)
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032191c88.0.1798565085872;
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92976535c88.6.2026.12.29.09.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Message-ID: <41ded3d1-9f1c-478b-ae10-821ce2d11b01@broadcom.com>
Date: Tue, 29 Dec 2026 09:24:41 -0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-2-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

