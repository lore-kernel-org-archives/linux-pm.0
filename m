Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565224;
	b=hJ2DWXv0mNa3Wn6fCNeB+QBTU0Et2DdtLlk/e2d50ZxbQ1lz+yg2WeiS1Ylsim6zRtBi
	 0VhpoFsRsFqE8g1AAK4mpkR35fVoK2Ql5LzuK6rpshXsgG5dQ5H9W8KAPOILTGTegE5CQ
	 YGry6sudsi5HUtHVh5nOIasCuZlgJaLb6T3YKLD3sgXPCx0rhP+yNeRyOh4awk/DcweYd
	 Ff6zUx1HMMkdllHz4TzAupcYqSPuY54kMXuVO5hiUPD+Y4Y3Mccn/Dq1vxO910XCygv0c
	 bNeYPpPVfoUCEFgwDjEkHsgv+71S7eixXVYnIMLjFpN6Inv2COE9KHqFR4HdnFflbmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565224;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
	b=fhp9LdSbCzUnwNUTxpTSlwjvyyelbwu5hii4TdCo6kPXgZH+MH4RmlKX6mQqzpAaTuzB
	 kQVAyoaBjNr+J81YcY4JUM7kTxzrDwb14Zm1uT6AA/Du+RVfnfS7vtmgiVbQm96UGRYvI
	 Hmnvz2VgaQUKW+ZnVAmJqYYwv2qtxBDsGkrMH91bSF1w5U/PvDRgSPPxxqRy2x1ESRrsb
	 k0qp8CpfKLKleGDft5VEfChkdw3MaiKNWA+Z/oxNEoRgoNwXPvLK8oQD6Wm89URZMOR/g
	 p2+DDNanS04JzhbkEIGYx3g8lcv74RObuNfj1jPfHoqe9y0Jpdk/pGtuIheNl3VpmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="IfMfT/jH";
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC03606A693
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC03606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IfMfT/jH
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so2949430a12.3
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:27:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565223; x=1799170023;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=vd7itEz/4vmeKD8xyJJhd+7YU/4lW/+cvyIFYXNBGlvkQ20xBNuprN88yHFFRJosAg
         n8DtkCIigoJTCptwOivSbCkx0MOOhVT51pmzPg8/rUhJ2TFUkyaNzPpcBC8ok3opCdn9
         YwfO1wP/3LXiwXQzLDrZrSR2SHChN20o5zmOh3Pqm3YAJuGzQAAXUC1F2iiWXSj+oyfd
         T81WnRo8TbJkYxPhdqJ6zcZpbPKaf3bulpK1UdsDz8jVHcmsaBuBkeUKiL95RXXCJsj9
         87arYSC+VbcC7araOuPk2xfquwS+TamI7DC/g+n66x/q+BMhzro/jR6SnxRykAZUTv32
         W/XQ==
X-Forwarded-Encrypted: i=1; AL+hErEhkQCQYrQtxTN/zL1Qq7Dl751Y/X6s2Ra5bm+K1/vYt+mLR2tgB7/gtxgIVvX7YNTV7PYQhkaPNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzm7jchPFl38JvzNS0j+rYM5e68qDdPbNw1cN9I8HlIUakgEuT
	uPZye/K7p36OeP2JHLMobWJXkEXaCZ0M6ixRzfwTu4mUEyI+gRf5ojhp9Y4n6I2KGrs/pUPZlkt
	tP9mSxSXgCg191U7kjIyr6q5wumKWeaM4r91Em41s+mjBtjXUeXl+GzbdvRwAsrM9gVhduEGEpa
	UlIoMyPMYW0GRPEXnKYlIWSbDZFiljm8myyfP7A0g9uBDu+jh1APtXAcXUBh39+uGWyeFIY0EA9
	UHlfVcRV1l3Ef5fR5o=
X-Gm-Gg: AZFdTZfke6UyK5byi6YyIaVOrztqxZAsKXsjO3c6tXwCEMV74bYI+jTkx5oWU3JkR/F
	CMpQICrLPy+IG5j9/iCYFBn6GVgHLOUb6gZkQH6n+ZBCFuCkgm+X3mXjjm6LDwX0TDd/D+LbhRZ
	RYPmd8KQzeHwkIGnDsEJuB5u0CrU3iOtC60fFAKx8w4wrpcFOpb65W/fI1Tqq9dSQgbK8IVejiw
	Yh0/G0QNtXMdFoH5RgnJa5jLNCNYTmoHhg7shICZYZGArCs6+9L90Ybsp7iFgQpglB9WHwux//N
	V6V7kfCDTBj/aB9AAbuuWZ4jpswnUGqLdPC643c450y/tUexg8NE505FKiKBufX2sr7DzOGTDNk
	RAMsxRQ2PFb1VGRYDV6Y8pLu7a9iQTrGSfd4BWpGW+MTUjEvhv1haLzMupeUEEOjtUwv5ZuicAz
	n2kNckJ0WsOmBp1l/EN0kIi8uE81SGRedtTnTp5ugzI1rtcR0oJzrCkw==
X-Received: by 2002:a17:90a:281:b0:3bb:f0e9:7b70 with SMTP id 98e67ed59e1d1-3bbf0e97f6amr10911645a91.25.1798565222819;
        Tue, 29 Dec 2026 09:27:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm17247270a91.6.2026.12.29.09.27.02
        for <linux-pm@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso9329667eec.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565221; x=1799170021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/AIaXVMQ2nu6Kg/Ad63SVdCA6Wmfp+giXallkokvqA=;
        b=IfMfT/jHRkLcxV9mzjo5Ht5BCpn9oMCmoFhrlv8aXPPpovuXa2oI+i1pJSFlbLV7U3
         AGh+MPfIwvFL1deTshORdY3Lz4C4o35C9JPDDILhMk+57pBeKTjVg2PiW3GLQnw8g5cF
         uP8sREHOIsS4swF1flZdgy+dKPL0eup5ONEU0=
X-Forwarded-Encrypted: i=1; AL+hErE+hiF7j6wVIvAczSuNaYZVYLPRBUu9owuKdkPA4uC9Bx8k3zaIjMiAQLc9aJ+DChH3+3rn48wZkg==@vger.kernel.org
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965909eec.8.1798565221210;
        Tue, 29 Dec 2026 09:27:01 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr37965856eec.8.1798565220553;
        Tue, 29 Dec 2026 09:27:00 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm89665563c88.3.2026.12.29.09.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:59 -0800 (PST)
Message-ID: <6a398b0d-58ba-40af-ac43-e1a46348ccac@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:55 -0800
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
Subject: Re: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-6-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-6-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Move the clock table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

