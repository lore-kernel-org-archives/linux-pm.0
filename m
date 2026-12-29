Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565205;
	b=lietHcpHzzyA4viAeLuc/mZ9OJiwALIYiS2b4rc8E81Oz0VLN8k9gvIuyvcaNGPQJyiA
	 OPX0804Y/WsQMGkLZABBwVjL/79DiQNR0qBGuX0czJKy7hgtITPNXFk8lZCdtif91gGXj
	 E4Es79KcEELg9vrVNN07M5yJdXakTlrW3jaV4kT9pvyZ0yhkBxKbink9mmi5EO1OiKZ2C
	 YzKdSxwJ/bQrbhMy1grakTT7a171zYdoYrAdTh7Co5JazUXihDhtPxuu7DBaGBjNtYSRj
	 e+B2xJoTRkSTOUFIWRzSctxgHHq2P/JpJiYoPEBOewIFHkSXZqunUh8mRbirMYHcEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565205;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
	b=im9y6HBanECJS+OzU0/j+C2qiDD6FBySaudGR0yJ7zEj3m2KVtgD5dh64OnZqeQQ+5vt
	 dqHIJr451GYNIdcPweAQE4AjKwv/CgIgBZGioBLRefZL6a7i8Gr8xaCgqqlZWuC4X08qa
	 1hbARLxAVv6F3ma1AOOSKKRDiBFOESl5tQsAz5qkbBapZsVvJNblIvglX5TDErAzeAFgI
	 GnlFsxygfM6vjmxDkib/GXeJmmI7AcgytqOsZMa2PxydQX4mo8ksndZ5OVle1J5ospgHw
	 t0ZFhv6YAeSzUyaGMmJ9hwWZ8s1Bz8ytGlosmTRABaCQ8PVBgCiaJ0pmY481UpW8/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E711B606A6AC
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E711B606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1469481a91.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565199; x=1799169999;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=e5rhqbbgNq/9NPmLdb1dfUb3jDgR4KCAv9M5pnchC6rU+W7VRbU49JH71GLvwKHYPX
         VSlsXzHLLNk9NeRMMAUDsTri8d61kV8R5uhAFNUa11XHoGNZvqfdmEBvl3TA9n/4Z/GG
         UdbZtOb+KHA4dySmef3J8KX0DYvfO9chpoT9EUcRQX8FzrqRzsaMB5IMto3BbXopBUhi
         Sx2wQgfHBwSZHTpISumrQgyAEPCyUGybl9BJigp281hLv2Gg0DJM+BgD1CJ+qIznW651
         ucUi4J9WAThufwVgP3pNMa/TENPMm8AjIDz5IyVpc+bNBIhzTIZFpiuEsENDjvb328S9
         Yciw==
X-Forwarded-Encrypted: i=1; AL+hErHbcJSFG5meB97V2QxxRXtQ0nYmnGkZy2J8ji88VZsxWzygpl8Wj1vu8CoFHdNuFy0t3kZbuDLS2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQOWe+VPk9DRu4EaMNl7M+GG6s2EroHwHiNxXVS6366Jket53l
	FHdcID61mOiNNHe9Iw4c9jH69tiUeDSkMQCdAukj8D2qDNeeiPZMuXXEhq9gAgaYT/cNj2/lJN+
	qwlKOFUmY8RVaacb1oG3MIhLLJVV9+c3EjV96hXjqKk9Z/3YBA5LdEwYcFC23PshxkcjS+wKim9
	RVXL+PCL4MJdjh67fkjqHfMLFDU1oUS6SAQbSXmrLGlrhz/KsdGthXbVF9QrdPMpAT9sTX4mUPH
	4d2rI7wOT8bENixNaI=
X-Gm-Gg: AZFdTZfEIS9v4SJ5vlQtPCu4leb5+t0Jf2xBpOVTnyZCXXZJUtDjefe7yjgNWGeQDRK
	lxZCRGiZTOFMRkg5zdtQvuCh6dH0KuSwp0j0JqxAc8lbfPNGy5veZY4/lmBzEDlB/+/3qyvQ+dQ
	jXVjtR7S/kdL8GXxnJaU28eJQM9gQ2Bc9CuYW+s+k+q1jiBG7A4HzGsB956WRGql+drW9WbJ4k/
	rpZdRMdlwgV89eeN4U9LiGHxh8aLxCW65JDQRNRZMOLfBMHgG9D9iHJuBorWmh7iPKMZQTnOVBP
	xwtoMMz6mhwpUfzeTezKMpAdUC065JSCDD7bFIKKE/bHvsu92PaSl0K8W6o1btOs8TnYByLhJSb
	YxskJSA5B1GHPHrBW8remlNe19w+YAUvM61bpU/69oxfXAPMkDmW+xTr+Ur8RBOoEw7pg6cNT8r
	aPPOvc84y6XYPlCK5OrlcONmaPCU6eXAMCsH6ytJBcM7poLJTM0703XQ==
X-Received: by 2002:a17:90b:1c8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3bbbb7d1855mr17578633a91.39.1798565199268;
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc257c2021sm12017545a91.5.2026.12.29.09.26.38
        for <linux-pm@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370609eec.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565197; x=1799169997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=ECR9N0ImyDvO0b/NJchnm1dv0cYwVx8DId5ecOdZsDQclD5JF79cDrbgOF8nKA6qZi
         h5CdLEFGGrCl9Iwk+xt6pKPW4StOc8TXHA+GN8EB05K/32ORaMtmS9CgTkpzlENeLbAl
         5M8KC9MHVucXENRyp9KGx2Tw8bp9HD3fWlue0=
X-Forwarded-Encrypted: i=1; AL+hErG4Xmx50Up/js1i2SHy0X+aaKJqKLsPwcRTP/cMJCYlZiHBIp3LiaVcsLyqHuiPF78BO7DLP3rQTQ==@vger.kernel.org
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378786eec.0.1798565197329;
        Tue, 29 Dec 2026 09:26:37 -0800 (PST)
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378731eec.0.1798565196511;
        Tue, 29 Dec 2026 09:26:36 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm58952470eec.8.2026.12.29.09.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:35 -0800 (PST)
Message-ID: <26bfa7db-c7f1-4f26-8209-c7c2f2c02d69@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:30 -0800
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
Subject: Re: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-5-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-5-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Add the PVTMON acquisition reset of the BCM47622.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

