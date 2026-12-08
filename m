Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773508;
	b=XVqTGIRddPsgSoVahZSMNuWSdTUbaMeRzhlG4RErSn5satZQ18fNN+H0JhjCAvsnWP20
	 GzmypgJPrVCUQ2T2tsSaaSSuaHCTpm/Ar9EJJfjoA1GeUNYYMqcLiNbKIPRclGXp8PMpB
	 gwWcURR7XhWtvs+TDLbj6SBgNUKK3WTKIL8SspyP5pc/bCmJNe/ahI67v6q/hDQhTmx8k
	 7q+r/+0eDtZEUqL9dza+reowK0WwTOv3I/5dEGn4Q/20HLcmgFblq1dRCYM3ah93cOHvW
	 eMIW9WI0aSssWk3UBp67Pbe6B9LjLLCwel3btHjuzlu2F332vfc9AZNu6aCVdZ85Wnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773508;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+Vzs6J4LOdIH/HA1Nm93mu6/Njn7xQjlUdyEOzISt10=;
	b=LCpCsPmxXBT27ZDuStxlSWnPpeAIB0x9sZZek+VZ5/aYBlWLhlJPkp9ZiwGbTGkcK/zk
	 XL24ygB1Z7TYK60RmLGKoPXpyfX1ASDMs/2tsF85GK/2SZ/PLnnJeQbNwWQm7rpLsLbiD
	 0p0i4Jj1qnTdN5DsZSmXeuz8cD3bli0IWTCDq/MWEafGLGUeuC4V9h33AFhEYRPKtMDlX
	 HGwa/LK0Ir2/Plf1IzMDjALVy7LQJzl9iJrYCy/LRt28TMoEB97W2NowRQgvyDZbgKLEL
	 YSH6to8lCi2qQ9dK0pKZ6wdOQXOprONv1qEKjUGE/GeAkqT+8WKURdZWH5BBF5PRIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=tLRsT0gY;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38169606A339;
	Tue,  8 Dec 2026 23:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38169606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=tLRsT0gY
Received: from [IPV6:2a02:830a:f787:8f00:5035:7c75:a0f5:29c5] (unknown [IPv6:2a02:830a:f787:8f00:5035:7c75:a0f5:29c5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id BC00653402A1;
	Wed, 09 Dec 2026 00:45:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1796773504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=+Vzs6J4LOdIH/HA1Nm93mu6/Njn7xQjlUdyEOzISt10=;
	b=tLRsT0gYcyuYAcOpnc5+LCHhW22/KV8byYoZKlKQ7SJFdMCVFrDY30CV+GRPHKixOQ/sNQ
	A/UPDN154vIrm91LWbksN+IOOiZyBeOwNdA1nQj+dDWwIq7W4MOJCSdoF/0zv0Gfr2DIfJ
	0p7GOUV9UkdpzDYISDqCp7KI6lqAbN4=
Message-ID: <9bac467f-d3d4-4c02-8c8b-b307237f1529@ixit.cz>
Date: Wed, 9 Dec 2026 00:45:04 +0100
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
Subject: Re: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
To: Linus Walleij <linusw@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Dimitri Fedrau <dima.fedrau@gmail.com>,
 Thomas Antoine <t.antoine@uclouvain.be>,
 Matti Vaittinen <mazziesaccount@gmail.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-pm@vger.kernel.org, stable@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
 <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 09/12/2026 00:38, Linus Walleij wrote:
> On Tue, Dec 8, 2026 at 5:35 PM David Heidelberg via B4 Relay
> <devnull+david.ixit.cz@kernel.org> wrote:
> 
>> From: David Heidelberg <david@ixit.cz>
>>
>> struct power_supply_battery_info stores the temperature limits parsed
>> from simple-battery ("alert-celsius", "ambient-celsius" and
>> "operating-range-celsius") in degrees Celsius.
>> The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
>> properties in tenths of a degree Celsius.
>>
>> The core serves these properties directly from the battery info when a
>> driver does not implement them itself (e.g. max1720x for TEMP_MAX or
>> TEMP_ALERT_MAX). The values are passed through unconverted, so with:
>>
>>    operating-range-celsius = <0 55>;
>>
>> userspace reads temp_max = 55, i.e. 5.5 °C, instead of 550.
>>
>> Convert from 1 °C to 0.1 °C in power_supply_battery_info_get_prop() for
>> all six temperature properties. struct power_supply_battery_info keeps
>> using degrees Celsius, so drivers consuming the fields directly are
>> unaffected.
>>
>> Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-battery data")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: David Heidelberg <david@ixit.cz>
> 
> First I thought "it can't be true", but of course it is true :/

IMHO, this format is cursed. I get why it makes sense to use it, but it's tricky 
to work with it mentally.

I guess the only reason this got noticed is the Pixel 3, which has two fuel 
gauges (so I could see the numbers side by side).

David

> 
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> 
> Yours,
> Linus Walleij

