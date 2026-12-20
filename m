Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773651;
	b=X+P2fwHa2N3thrzLk7wzraffT45IxZMnj70jJFIGj26gD066QuR25byyfOQyp8FO2Xvv
	 RxPE3acPGndi5JIqtS1bbV5SHlj+eHpa/T5/YZ95vxMR+HCwqA0IAngYw68LyG4Kx/h+k
	 c8zIVlNdPbDERIGBAziJLU2DsQ5q7nlbkmy6/lR5jG/YUzaqr/Owel6xmKVByl8PoYFRM
	 uaYbRiiiXcKPLPEczu1pPvAo6qgnh+Ht6sj91+1mxaDbMAf+dHHxaIPlC3OmLOvcsrXc+
	 oLQoV/e8E65kOvn4+pJ6LoIxDi6hNGvi/WfN7M4t9ShcnMZCpZ+HqfB6Rxa8ZoI5i5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773651;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2ANpU8oIVpxPmFDXgvx6PYXlRXqVIPmxha6zkOjJOmI=;
	b=RcPOzWeqqL15+q5GwyhtUMk/VfG3tmAiDQ6CWYTaj+2An4ZS93a2DQcZ4DxgU3N3JZur
	 J0r6cMsUdQ38+J3gZz5s7IS/iACSopxNiA/zAW0u0vcA3GLdLBNCIzSRwvQDLAlLh48bK
	 iAEGGHI5rSl33n4jhoRKs3G+NTUCd8D7lUh6v0+2FWa3mz6/K1OIy9IGmBZh2X+8uZWxV
	 k3ahWIMnrk7DCgXtSX0EyJraKmKLlVzTOU5hthLsqOX0HTU/sRTZ3OYLmZVbYeM5pw5kC
	 NdjkWKK6xni04caTD/DZebkMZhDVulI4f+in9qL4kjH3CgeA8zxEAIxRkCwMaHJysTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=MAGrH+Mu;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3376C606A31A;
	Sun, 20 Dec 2026 13:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3376C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=MAGrH+Mu
Received: from [IPV6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9] (unknown [IPv6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id A42735340295;
	Sun, 20 Dec 2026 14:34:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797773648;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=2ANpU8oIVpxPmFDXgvx6PYXlRXqVIPmxha6zkOjJOmI=;
	b=MAGrH+Mu+0Fvvt98qyBPg0CDqoNH7vP0xEHhJS2Yz0Rz8o3Sg8z0WyrMKDJYaZDhtuy4eO
	tau6Bc88TqIMW+2TobY2gqmNQFlB75iF/yD6bbrSs0UhnIbrfD5Tbnv0ul97oWPa4sSheR
	2J0qHn9w13mXaTu0LzEp7zYwaFRg+/g=
Message-ID: <9bb945cd-4b10-4780-a555-c013030d0d7b@ixit.cz>
Date: Sun, 20 Dec 2026 14:34:08 +0100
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
Subject: Re: [PATCH] power: supply: bq27xxx: Warn on unrecognized replacement
 batteries
To: =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>,
 Rinat Muhamedgaliev <rinat.muhamedgaliev@gmail.com>,
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
 Marco Mattiolo <marco.mattiolo@hotmail.it>
References: <20261220-op6-bq27541-repl-v1-1-cc5c59e305ce@ixit.cz>
 <20261220131218.yb6tdhpp2btv6bv3@pali>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261220131218.yb6tdhpp2btv6bv3@pali>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 20/12/2026 14:12, Pali Rohár wrote:

[...]

>>   #define BQ27411_DEVICE_TYPE		0x0421
>>   #define BQ27541_DEVICE_TYPE		0x0541
>> +#define BQ27541_COMPAT_DEVICE_TYPE	0x7411
> 
> This part of code starts to be unreadable. So...
> 
> - We should keep commands sorted by value.

It's sorted by value (don't miss the 0 vs 7 at the beginning).

> 
> - Above 3 constants are enums returned by BQ27XXX_DEVICE_TYPE command.
>    Enums (either real C enum, or list of defines) should have common
>    prefix, not suffix.

Make sense, I'll add this one with prefix, but the overall fix will have to go 
to 7.6 I guess.

> 
> I think that I wrote these comments before, but AI was not able to address it.
> 
> About name "BQ27541_COMPAT_DEVICE_TYPE", this looks to be too generic.
> What kind of compat? It has its own unique identification number 0x7411,
> so I guess that this battery has some name and manufactor (even it is
> not TI or some TI-supplied one). It would make sense to put the real /
> correct name and not hiding it.

No way to find out (search, DeepSeek LLM search). Information not available on 
the internet. Nothing above the GitLab issue without additional info.

I was thinking about UNK7411 -> DEVICE_TYPE_BQ27541_UNK7411

> 
>>   
>>   #define BQ27XXX_RS			(20) /* Resistor sense mOhm */
>>   #define BQ27XXX_POWER_CONSTANT		(29200) /* 29.2 µV^2 * 1000 */
>>   #define BQ27XXX_CURRENT_CONSTANT	(3570) /* 3.57 µV * 1000 */
>>   
>>   #define INVALID_REG_ADDR	0xff
>>   
>>   /*
>> @@ -1200,16 +1201,21 @@ static int bq27xxx_battery_check_device_type(struct bq27xxx_device_info *di)
>>   
>>   	switch (ret) {
>>   	case BQ27411_DEVICE_TYPE:
>>   		detected_chip = BQ27411;
>>   		break;
>>   	case BQ27541_DEVICE_TYPE:
>>   		detected_chip = BQ27541;
>>   		break;
>> +	case BQ27541_COMPAT_DEVICE_TYPE:
>> +		detected_chip = BQ27541;
>> +		dev_warn(di->dev,
>> +			 "Non-genuine fuel gauge detected!\n");
>> +		break;
> 
> And this is the problem which I though that will happen...
> 
> We are dealing here with two issues and fixing one will break second one.
> 
> There is a need to support bq kernel driver to load also with wrong type
> in device tree. And another need from bq kernel driver is to load driver
> when the type specified in DT has same/compatible register layout but
> battery identifies differently.
> 
> So for one feature we want to ignore DT specified type and use battery
> itself for identification and for second feature to ignore battery
> identification and use exclusively the DT type.
> 
> Well, both of these features at the same time would be possible only if
> the driver would contain list of all identifications numbers and mapping
> table to driver BQ27XXX constants. Maybe completing this list would be a
> good job for AI to parse all TI PDF documents and extract identifiers?

I'll give it a run. Could make sense here since datasheets are public.

> 
> And why it is needed to put warning about "Non-genuine fuel gauge detected"?
> If the driver recognize and supports it, then it is not a warning anymore.

We must report to the user. Non-genuine parts may have issues and imperfections 
which original parts don't have.

There is POWER_SUPPLY_PROP_AUTHENTIC, but that's not enough as user-space not 
actively using it. I would consider dropping this warning, when daily driven 
userspace such as GNOME, KDE, etc., implement some service menu, where 
aftermarket parts are clearly visible to the user.

David
