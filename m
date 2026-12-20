Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771305;
	b=AeGQhDP3B+A8v3J1D9f6RqoXjRoWJxQRf0ftq5T6AatKwSKv5VaI2HKFet/wqNPvTdvU
	 SF/VfA5YVZKBobZENWJvM7oPMbq18cr6UB5eX6L2skN35AmY/V+8g6aTckx6WgbqlYWAD
	 oXn4S/79oUc0ePrY3pJHy0nK+uXGBhBP67jif+NMfIWL93ckQx4G6u/Pa0bVKv2zduQlA
	 d9h55Js2B+SW9pbzgiGg0/QOMnJ/E3t1JUfs1igTejYPp0BydyY6U8aRJ79jb+z8P3qmX
	 cm4z0pRpVqHS8QbS/Vpe3eLihelQcwPLg5B7fRJd7vge6jCV0SwAcWS7aphZXggKETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qym3Kz/zJKCcZ4ytwFTxjjpVkhhAGLdaTjGB7dQ8UKY=;
	b=l7x9ATembJZiyAagVw0VCdzpE40hX2vGwgjAd/o3GNVcqE18D7P3ZxDF0ejzHIhcYUxw
	 8zKr6sdZZBGc3LB0BhyJzL6P02yf3j0ubEYRt47aovmqMjN0M1fzPqkSTUqru0Eur8kaD
	 cQisAWvDDyvjXgeavTKhAdM/qItvE7EC7C5C3AWdIT1ra2HU6+VBSu+2uyHI67UIv5wa5
	 13HGS5G/DLmVRCAcwMl0fkNTKu3mmOO1iH1AyGe/eGH99aycgvvG0ewc3i8yWe6SluR5E
	 kaxyp/rYv9RZosffn9jMuJW75gkOHwNex8rR8p+TYZ6w+Gg6NfaqI7g4mebVEf7H+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGxvWPqh;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9D2606A31A
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 12:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D9D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGxvWPqh
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd84544573so24974585e9.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 04:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771303; x=1798376103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qym3Kz/zJKCcZ4ytwFTxjjpVkhhAGLdaTjGB7dQ8UKY=;
        b=cGxvWPqh1GUE124HyUBcwCUbCn6yu2ov1VJ5mVNeBO2+Iw7dIgKYa7zv7nWPwriPsW
         ZIqJ0Ipdktb2/KUrugwY/SZ7oc/UMnqFwEXuHhsnRex8SdzOMJtu4n8WV/AvXO8nUN+/
         /tBWPl73i/z8Dvngf+ST0bgiECi+/bASA6tZMOlMvpX8vvQJUYRNp7g/SHQazGGEjuaF
         qxUoLzVZUUCsGIrjJRzWoi4SbU4FbP6+8aAYYM/SCfkLNI/+lEHs7s1rTSZCezsDnoN1
         0f/+oViCOR4KG+fs3YHTJDXtbiRTQZbi70Hdivvo83H+PnbbsARpMbJXhADae6tjvRGl
         ZfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771303; x=1798376103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qym3Kz/zJKCcZ4ytwFTxjjpVkhhAGLdaTjGB7dQ8UKY=;
        b=v2LFRcv+D5RDKIxz9ynvJgoOFbXmHykYxbaU2BlzmAW1MUpPw6VE8OOS2rm39nwtFn
         G28VKP2hJi3AQGhKlTw79G50vs5k8z2eeo4htwYTll7Z2VHnfboKOBralb0FvvEgyqYu
         DNlFED4h2gwwHgGIao+ZBggVj06GMTyuzv7ra2rCDfjxCk3cw2vbmRDB29bGBMwH1zVY
         oqPZvBGV7d+ztDzjHZe1idACE78XXzpGsIkcCHi+5FzVxU8ZLtCJifBEImlhFLfEuoY5
         kVsskPiPSizOLTb709Jiy1nZgX4lKAz0JbvH9XO+cFjGoslKjA8W/B/+OnMr47dLVtwG
         JBNA==
X-Forwarded-Encrypted: i=1; AL+hErGm4gVxX1PC/hCdqJDHvmCjEWge3avSVA7qY+Pjslp/uFvKTorKUS+IwIJIokvzP6SJbGiqyjgCpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNrc+mVIUbNFgR2NP+7+ZPNpgSTw355kztUWkNcEeCgGibjkwX
	Qexei8FgdtPzgc3VNLDReQmO3EWMCeokDOCNpCtfhaMQiS3hNK+R0aiX
X-Gm-Gg: AZFdTZcl1uiMRBP2wmi+SdP/SU12QyrQ8c5YplVKG2F+QEaBlS1o8QK/bGrKjgDjbjF
	B9AsEVllS9FPHWozJwS+QD1R11t/3uTbIlLlcsJHt2MHuHRiNjorml3ZKEctF+H4IhxOIQVnixE
	twHSpsk3K+Ii6m7VZfFG7xwPReWhs6eRWgw8y6vF+g2684D+vmlujyEs65FblZW7+1tutQU81Ve
	FbB1MOGmxj8gXmrlxtNr2lKhLIgOJwGwvN/AOCDVWyZjjrWZVY44hNlspRiJWIxkijRPxKLWBJm
	QENw9sK7CwgfIyHT4VMfxdeE3sbhm1iqeQXmHoLdixKXcDSgO5BhcPXCCrR+hK3ytyaEzj5ijTJ
	rM5maDFLUCu7z73MQX0Z4nuAlAOpBpezPYFB6OQl9aEVIy3lwpVnVTw6ofgpnkNCaLuUp+ByMkV
	4QPnUFlNinKubiR8Vyn6CJwfW6hgX5AenzDUwGVbHcKerYKJHK4sEHgYh9xdcVM+cumVtfplYn+
	+K/cZVUUZfaSOjTTLfgrUcefabx1/XDAgwPmvcgk++pFMdOaDvwrYWDjxxJg1AzLIaixj3mX5DX
	sq41lJjL/w68dVMjK+0O02H2Qfssw1dqAJrl4n8D2orcRyAlwWofzi2qQqa6Kw==
X-Received: by 2002:a05:600c:2a8a:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdb77576e9mr30754855e9.29.1797771303231;
        Sun, 20 Dec 2026 04:55:03 -0800 (PST)
Received: from afrika ([154.119.99.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm141802125e9.0.2026.12.20.04.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:55:02 -0800 (PST)
Date: Sun, 20 Dec 2026 14:54:58 +0200
From: Sicelo <absicsz@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
	phone-devel <phone-devel@vger.kernel.org>
Subject: Re: Drop POWER_SUPPLY_PROP_AUTHENTIC ?
Message-ID: <ayfQIp7vV2coQijM@afrika>
References: <f5a7e1bc-bad8-4c3f-a83e-c11a638834ee@ixit.cz>
 <aydwWboOljZXcqfs@afrika>
 <9113a7cb-a378-48a1-93cf-d0b34c51a916@ixit.cz>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9113a7cb-a378-48a1-93cf-d0b34c51a916@ixit.cz>

Hi

On Sun, Dec 20, 2026 at 01:08:43PM +0100, David Heidelberg wrote:
> > That is exactly the purpose of this property. So if the hardware is able
> > to report that the battery is non-authentic, you should absolutely have
> > the driver report this.
> 
> Yes, I'm aware that this is exactly what the property is intended for.
> However, I'm trying to assess whether introducing a driver-core attribute
> and a corresponding udev event is justified here.

In the kernel driver for this battery, this would be treated in the same
manner as POWER_SUPPLY_PROP_MANUFACTURER, etc., since it does not seem
likely that a battery would change its authenticity during runtime.
Specifically, power_supply_changed() would not be called in connection
with this property, thus there would be no udev event.

Inside UPower, the property would go into a struct UpBatteryInfo along
with all other 'static' properties, instead of UpBatteryValues. Thus
even in UPower there would be no dbus event for it. [0]

[0] https://gitlab.freedesktop.org/upower/upower/-/blob/d7f77cbaa39e59d474a253bc6de5a15ae0cae519/src/up-device-battery.h#L52-L106

Regards
Sicelo
