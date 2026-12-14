Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272603;
	b=k7aRAQVvjm5QTFnybiQTys1NB3VuhJO8cA+GIh8LLISNY/iXrn9utNDQa/IEgPnchqZ+
	 OMCKGYy1vYRIHY/GI75fWjtmPqIZMZ23R/nl4HC1pGWsEFSVh3ikr1ioFsB0Z/j7/a18S
	 /NAFjwuAJQftkivOjgcowSXzGQbHCqA9Jzlyzm1q4/+OR203Ox6rTI7V/lUerfMP7yaLD
	 u6v5iSi/tH1Vn808VSDTHRKuObEvfgswLUkw5wMVGyc9LFoGELNXIv6hTWn7Hl4KfPe49
	 8RhWQ0MeCGW1CkM5ir2ECHb70MyYDzHD55Cuw4xM1KkYFFAK/MD8kJycWg4vMF93OLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272603;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Jz3r/ozFP/BdoLab6GDnH1aUuPk5p9GxYhuS0elzyFw=;
	b=D0NKPaIYFIA5Kxo21kEomusx+oMW5bpIuQoc/6/0adQY2VOOgfsUrYxtVmVqE++UtUSH
	 HvO5M3LdHNkvEBkaJjdMqFlhVX/5IulUSNZf9boiPe9A083Yb4r6iERk1L524dhU3Q1Vl
	 smxOB3EHbZ7GWixxE/rJdjLDxSSKLpa1y3ux3bhjjCSYeHcVxFgOzbzClFIRzGxdgSCOR
	 5AeBfbVGiICGYL6HfCzlaVMRY+suBFQ6nTEvHdgLq0SShmWOCvgSsrjufynLYXcih4sho
	 DRxEakRzU5ngFhU71d6HOFiWQz79v8WaqvKwRPPIXeSMhvDXulfRxgQMaCIEObM33rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BTVOMJdU;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DB5606A321
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 18:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DB5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BTVOMJdU
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f05b465cd1so20883525ad.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 10:23:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272602; x=1797877402;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jz3r/ozFP/BdoLab6GDnH1aUuPk5p9GxYhuS0elzyFw=;
        b=J5uCQV2IKiOHLjsrWWDowjROM4MsOQEXWoRdpYlPJCMj9AGM20RXUQzC9vBMyMSbB9
         zgvgJ10mooBK01cgBdoPQKtaillr2ZYJGG8Ki+AJnasIY//oZZD61+KI9he6ZkprbR7M
         hXINQTBjP2g8bsJ/OzRL3NLLako8RKkLGAj5kMK1bPJ6C6D6Qm82PBiDUDoFH+9btwoE
         E/Jutfl4nQ3INDGjZODY9IZAhQQZx5SKbHeqV7RstmqBD5n24AjJofLQKopah30bXiaR
         ylYW7D9UvBOsN0++cxEQXRJ0CixseJXX+W1Yhju4iJGUAVnbxqzy7/jStDwJ6MVDPzxr
         kfKg==
X-Forwarded-Encrypted: i=1; AL+hErHms1S3DucItZ5MmvFZJ/UPnNfRxtThXcsuOWIBoy6GJYY6+5WZgr6akuLlqQGn7J2iqTaQY02yYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSCqmjkhbwSOSKVQTBeSULD9RBF4VgkO/lR9XF98Y5hp6CY5Ej
	PlH3GsYT8URI1OMojyMJyivCGKqv+Ip8FAxUj161MZIPEKkdrhCiDGVlSOY2XTBUYKv1xR01Kyf
	RXTz27VRSTmRjCEV+fL2llarZZM/J1QfZ3qu+C6FNo8QGclC83ccf+uNnaVPVbTKTPLsA1nZmvo
	qH8UHFbV+xNfQhErq3PHBklaRVI/s4RQfA0wUjaF0sjoROrAOPtekauZtaiMBNwEU7xBq82pYxu
	GLxWePJhsd4eLlDBl0=
X-Gm-Gg: AZFdTZeBZoTzMTTT5OWk8KeKH1xFfYkMBLGqsQzk1AJAul9qI9XlMj1qlsoSUc/8HGL
	xWBR8HjO3r1Fe3sBAZVAgb9fs7wQI/rvQoahqNlU9v+kuVX4YkysmXSBSAtTVNLwbcqkdnLfLwe
	SPV9GBbLTHQFXs0/g6LEH7hab2xVBF4lcxM5OLNV/Ski3hbjf3caJtt30Z0ST9eC/Q0Z2hh3wJd
	692pLL4ov4u2kA7ta80gvMp0OdwdjzanrQ5BagQTDH0HCa9D2tx02kxTYlZeGNv4N7bs3Zr5UkR
	wWSQPKAuUF96TvH/Ob2sICWIqlNcdGI1oLljz3THQMSF1UY1Cmxn5bPVDN12uxaP1YEKwZqXVFR
	wbUYDOZzDszl5JNFueQGNLodvGsIIgTe8iGejNTEMLu2Mr+fkpfPZXy/MMTU0byp8uA+lMi5Nbg
	NLKjAH22loYWNjBvwm0n5TN6yyemagXEGVRkkhyQ==
X-Received: by 2002:a17:903:1b68:b0:2f0:2aca:6795 with SMTP id d9443c01a7336-2f49f5193cdmr63420225ad.18.1797272602012;
        Mon, 14 Dec 2026 10:23:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f5031719f2sm27895ad.55.2026.12.14.10.23.21
        for <linux-pm@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:23:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so1265473c88.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 10:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272600; x=1797877400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jz3r/ozFP/BdoLab6GDnH1aUuPk5p9GxYhuS0elzyFw=;
        b=BTVOMJdUFJW27wOJvqa3iHYkPi+NukSDur6xbgJYmRTfEpDu001M4ypnU7Nb/S80R/
         kCYX1Zkj8pyZr3SoWqh1gh495lQ/zcq86GbSCmGDZgbZqm2sDwpeRqFrTB4tm/u/pSdC
         Bf4tH0HlpDdsnQcqa3i406Z4jy1PrBMiQcdfI=
X-Forwarded-Encrypted: i=1; AL+hErH2Jl7x/4cGVSGhtMI54pDErFcDg3Xa3gOfUBgAKGYBzjBLhJ8IZelkEe/qhMwgWf7vdRKAb4Ov0w==@vger.kernel.org
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr6299075c88.39.1797272600009;
        Mon, 14 Dec 2026 10:23:20 -0800 (PST)
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr6299037c88.39.1797272599025;
        Mon, 14 Dec 2026 10:23:19 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b77c3f5e17sm2566348c88.1.2026.12.14.10.23.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:23:18 -0800 (PST)
Message-ID: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
Date: Mon, 14 Dec 2026 10:23:16 -0800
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
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>, linux-wireless@vger.kernel.org,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, bcm-kernel-feedback-list@broadcom.com,
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Grigory Morozov <negrusti@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi Wadim,

CC Grigory,

On 12/13/26 03:33, Wadim Mueller wrote:
> This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
> cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
> in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
> 5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
> embedded bcma bus. There is no firmware CPU, the host runs the MAC
> like brcmsmac does. The vendor uses the closed wl.ko.
> I wrote the driver from reverse engineering of the vendor wl.ko
> (disassembly) and from register dumps of the running vendor driver on
> the same board. No vendor source code was used.
> 
> What works on both slices:
> - AP mode with hardware beacons and station mode (one interface per
>    slice)
> - HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
> - A-MPDU TX, RX block ack, one TX fifo per access category
> - hardware CCMP keys, multicast after the DTIM beacon
> - channel change inside the band
> - hardware TX power control with the mac80211 power limit
> - monitor mode with the signal per frame
> 
> Not done: HE and power save as a station, MU-MIMO, OFDMA,
> beamforming, radar detection, scan of the other band (each slice has
> one fixed band).
> 
> I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
> WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
> 275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
> rebind and kmemleak loops are clean.
> 
> Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
> microcode and initvals from the vendor wl.ko and the PHY and radio
> init data of the vendor driver (as op lists for a small interpreter,
> not as C tables). The format is described in ucode.c. I build the
> file with my own scripts from the RT-AX56U firmware, but I can not
> share it. Arend, would Broadcom be open to put it into linux-firmware?
> 
> Questions for this RFC:
> - Is a new driver below brcm80211/ fine, and the name brcmax?
> - Is it ok to keep the PHY init data in the firmware file?
> 
> Structure:
> - 1-3: bcm-pmb power domains for the two WLAN slices
> - 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
> - 6-13: bcma support for the embedded WLAN bus and d11 rev 130
> - 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
>    BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
>    The other patches also apply to net-next.
> - 16-25: the driver, split by file to make the review easier. It
>    builds with the last patch.

Whether we go with brcmax or another driver is beyond the scope at this 
point, let's focus on getting the bcma patches, pmdomain, dt-bindings, 
DTS patches into their respective trees. Meanwhile let's continue on the 
side with whether a new Wi-Fi driver is required/desired.

Thanks!
-- 
Florian
