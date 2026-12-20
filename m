Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772054;
	b=nOpJ35A2SYWzhCfb3vXiVPRMWtcU+T0dtLLn9VUZXQUGfbaDqUH6stZpZHCBN05q2LL8
	 Vpbvm53vX3uBNghCyrgYoYTgQHBTj3GB+bDy2i3ZyIUsUbRBWvzJCC9Tq3NiTSa8dHgo2
	 4CdkVwoG6fb0eDpP5NEGtgDArvMyIhXGwjmLD7M1/fI5VG0peIaVYGLfc+OeP3xgZJHYe
	 NdSiA0taTQuqyIpKBSCj3bSU781BKZMQu5DIVzRoBcDmR/Mp0jc8T+E/SgOr8sw0nDCST
	 PxISL08Y2qPe1duxbZUw8ELXLPP4aMNJRGNI8sJFMi4Jdm3TKx++yQd5rwPD0hrFy1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772054;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PUlEnqLKE8s03nIZhvqL3fxyFgavPh+hJxkp7nYwXe4=;
	b=JYcjfItfeXw4YieYbTdIle8g49ueC4tS6fmkWLWHIkRUPqPa+rhOL5DMRSyDYD7RCtF7
	 LQ70SfLeS4G3u9ioKBTax+hmssdAZNVUouZ1DuPfSrfkgV7T7jr8kX7ikBpV9ZrMqv30t
	 DAcs9IhHYOMl7GlEnKJQ2hwtgOesJyvmDmKQqQt+hXs3FgC/pkeN1sCuqd+C9S9R8GMtQ
	 oq6CQj8ntcBMFLNjx4ODlPsWhuVRJCcTp4bL7kkkmFNGrBLx1h7/KXXFZKtr4uv1NQ982
	 9uq+YNLGzCwJlltj5cpqirssNzqsJuAIwVg3ScRgjCVxjgffMkDD4N3LrojYUEgs7oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Df3gOuzN;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2BC606A31A;
	Sun, 20 Dec 2026 13:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Df3gOuzN
Received: from [IPV6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9] (unknown [IPv6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id A8B2D53405BD;
	Sun, 20 Dec 2026 14:07:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797772050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=PUlEnqLKE8s03nIZhvqL3fxyFgavPh+hJxkp7nYwXe4=;
	b=Df3gOuzNGtoiUDrxytUQUGqN//QyRrARNGVNCv1mbex/bR7hFtIgf7onIc9NJkET9Qfdx9
	lp3xkdfe7/wl1TGPz5A9SAaEremAkZ8FmK2QpuSRER/6Y1Ivpo8tOknDisjRLePOSvMY3X
	iWtw2s3Wds40PN9iLPKmpRjmjJJOZNs=
Message-ID: <4003720f-d74a-48ae-a026-d4b21dba2c68@ixit.cz>
Date: Sun, 20 Dec 2026 14:07:30 +0100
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
Subject: Re: Drop POWER_SUPPLY_PROP_AUTHENTIC ?
To: Sicelo <absicsz@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
 phone-devel <phone-devel@vger.kernel.org>
References: <f5a7e1bc-bad8-4c3f-a83e-c11a638834ee@ixit.cz>
 <aydwWboOljZXcqfs@afrika> <9113a7cb-a378-48a1-93cf-d0b34c51a916@ixit.cz>
 <ayfQIp7vV2coQijM@afrika>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <ayfQIp7vV2coQijM@afrika>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 20/12/2026 13:54, Sicelo wrote:
> Hi
> 
> On Sun, Dec 20, 2026 at 01:08:43PM +0100, David Heidelberg wrote:
>>> That is exactly the purpose of this property. So if the hardware is able
>>> to report that the battery is non-authentic, you should absolutely have
>>> the driver report this.
>>
>> Yes, I'm aware that this is exactly what the property is intended for.
>> However, I'm trying to assess whether introducing a driver-core attribute
>> and a corresponding udev event is justified here.
> 
> In the kernel driver for this battery, this would be treated in the same
> manner as POWER_SUPPLY_PROP_MANUFACTURER, etc., since it does not seem
> likely that a battery would change its authenticity during runtime.
> Specifically, power_supply_changed() would not be called in connection
> with this property, thus there would be no udev event.

Sure, my idea here is to implement attribute such as "authentic" not limited to 
the power subsystem (e.g. for panel,touch,battery, etc.).

At least for Synaptics touchscreens we're able to detect various simplified 
chips needing workaround in the mainline drivers implying it's knockoff, thus we 
can mark them.

 From user-space service menu there could be available information about 
replacement parts, **including** the information if these are parts are 
knockoffs or genuine parts.

If this would got implemented drivers-wide, I believe this property would lose 
significance with currently no known mainline drivers or userspace implementing it.

David

> 
> Inside UPower, the property would go into a struct UpBatteryInfo along
> with all other 'static' properties, instead of UpBatteryValues. Thus
> even in UPower there would be no dbus event for it. [0]
> 
> [0] https://gitlab.freedesktop.org/upower/upower/-/blob/d7f77cbaa39e59d474a253bc6de5a15ae0cae519/src/up-device-battery.h#L52-L106
> 
> Regards
> Sicelo

