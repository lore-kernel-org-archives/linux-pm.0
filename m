Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276585;
	b=W0JenPPpvYAF8ktu8YCtYkm2o/PM9Aj4DD0kA1Qc0L8wfhz3t6Hqqy5igYta1a2hh1wy
	 vrqfIRibD7eTO9owUULL7tlnkLrlTsFKrM8xGK6tQNVepEtHeS3KOx2ukoflgBnHTg1J3
	 XhNxoKTBTCbbxpAKVUMHw9BpcsgRJP13Oy6XCArDA+O9LkXd1u/H8pDd+EHaAZLVPxmzl
	 DXNObz4d0fd7FmmTjSx5aU1PPWbaHh1Tyv9YToWHG+4ZabWUkfZH23pirTEdTp6jvgXsV
	 Lf468Sg1WOmqlGimHA/nJWnwHTF0f2GZLmV+3qnreKYiD8p2HuIm317F4grP7rGUk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
	b=lheB36F7VqlQtbawXRSDYDgGR5aAF6Eis2b92IMtPumpU53NhVpxi5froG9mZqUoLSz0
	 coiTk9opQdEiP3/edoMmNGfG+DMTnY7eQnt6zPI8ZP8twjNqHa0moTTNcRZw1ks456wXf
	 A7MeXVrFO3ZDLAARgzAJ684skEH9fA53eaM3Vt4LxwizxfZsUZx2AoExUgnpdsNX/Ajy8
	 F1b10769XgRTzwOD4uITMqWnVj1cOlAo2jWamXbXpUZnwt5UXmrTnXKB30AAJa8Pbq18O
	 Hi6XwKmI5iA34aU66lRIQOYf6pP0223Lndb2kPTJCaFy/9hOOGfMMcmmQxtfJgyCerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA72606A321
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 19:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA72606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso689903a12.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276583; x=1797881383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=FCheyKSAiI1CtJ2kc2QQ9k6jlSJmKll33S21jvS9+LCtZlKvybnlt9tyXUVgSFdyrn
         IujYAffbX+Mj2l3KW2li2ZiVSjnZlLIxDUibT1XCHkeApl4ljFXwO+PsjeEHhJzWy7sq
         uc/c0bqS2zIEfgrfXQXhkPpzkYTrg40581C1ZyqgmLIxD9c70/CR7wXpXHTg/Uefh4Dp
         BXtfNAkup/sUyCC6GA4VncSQ4Eu1EzbbytpCfjbw57y77JnDmWxrCQb6bwQ+3fDBdYbi
         nXSYQ7fSU/4bFrNFgm5P2J/25/y/lCjTFHT7yJlNwk+xI0CwI3mARUJxTs2/718MK5LT
         mVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276583; x=1797881383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=RAHMSXrzpBXdhWyMPmZ3o0To/gIGIq61+maDN869S9Zy3U7FbmVtZJFv4ofGpz4hKD
         62F2veYIkKg1XHwhn6F/F4eua3C82ogTSshwKPkJBhkgLWO6mLBSlDarnxCKQLVOlQkP
         ZZ1o9H1ate5aj7tsXXSIyNoRdN8C5ASLieiXF1uCObAV7S5iMddmf+8s0CiweV4Zchf/
         a8fWll5JA6U+Zw4+9oFvpfZmSTZ4knRyqe3fByVupFnp1Jls5ind7BKdy00OHbZ0mWDu
         uRjZAYIFF+FWNPZavyxD4WeAlrkNps7su1xCTjsqZsYN22Dk0xwh9d//1QYvEmx6b5vr
         RX2A==
X-Forwarded-Encrypted: i=1; AL+hErHcl947qo7U7b4Uz25mB89Gm2LNr09ZMrWP0qjCaUzYLObH//A8e7XFVOhbEkSzYVo6rsp2DpBbpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHD9ODyMPHSGDPlqLu6rlupbejkO8ta862SAOYTML/ViD9M3vT
	dbAGp+DDqzRbi+aXIUYMSCAj3pY5AtkHjYwhAkWjQjn6njwGYvTdICL/
X-Gm-Gg: AZFdTZcDafhpCfhwQdXPkj+JOgtzKOO/MBKrxOzT0hQJMhRMPqXCL1bINRrOUOMIVhY
	d3E8A0VNO6kk2Rs+qjTaNfvX2l6OMYfNf0FeuUPxEhQ2qjjOZEIisHhw+pN17hCGrzj9k69y0xM
	TiBgYlmX+XebNiy1MKQbx8fB34EfhES0isdZLVycXTvfMmySA9YiJvskL3SR/KTs3tBu5CFz76f
	PCTwVAC4KBrKx/j7LJ3vhL1FDas7DU4nBKPA3GiLl3I5nBy5r/R4nazLruEJw5/hAlNdpXl6yD9
	O4FrfZgFQS3eBtQt+yY5fLix1zbRljjrSF3K7GRYBCUtMJftflNndmLT0K4K9dMwHoaCmNAgj54
	XQDX7XO3bUaTGTnN2njLsDDjuHN8+90AA0TS0NPLbKVUH1vx0RQa0A1blZXSl2Ki+9e/M6YKeka
	PaXQUXlCUu/NZIUekxKNRAtU7cKX1alulPjkgx/BrxaY8AZiAKm3O4CGLb0Yq9/6OHV/Mbxd4bg
	s1O/ZMLagoq0xyxY1egvr3QNlYHehmGKfS3C9YkpxfBrd6icbrF8t0TI0KsPiVMzTeX8+zNfCBd
	gQXh30W9/J1q5YOUxboiEhtBzQA=
X-Received: by 2002:aa7:cf88:0:b0:6bd:2fdd:4d32 with SMTP id 4fb4d7f45d1cf-6c7c5afdbe9mr37530a12.1.1797276583383;
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2399264a12.5.2026.12.14.11.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Grigory Morozov <negrusti@gmail.com>,
	Jie Feng <hjf3108@gmail.com>,
	Alessio Ferri <alessio.ferri@mythread.it>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 20:29:35 +0100
Message-ID: <20261214192936.3524787-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Florian,

On Mon, 14 Dec 2026 10:23:16 -0800, Florian Fainelli wrote:
> Whether we go with brcmax or another driver is beyond the scope at this
> point, let's focus on getting the bcma patches, pmdomain, dt-bindings,
> DTS patches into their respective trees. Meanwhile let's continue on the
> side with whether a new Wi-Fi driver is required/desired.

Ok, makes sense. Jie asked for the same split. I will send them as
separate series:

- pmdomain: bcm-pmb WLAN domains (3 patches, on pmdomain/next)
- bcma: embedded WLAN bus and d11 rev 130, together with the
  brcm,bus-axi schema (on wireless-next)
- DTS: WLAN nodes, after the BCM47622 / RT-AX56U board series is in

The cover letters will point to this RFC as the user, so it is clear
what the bus support is for.

Thanks,
Wadim
