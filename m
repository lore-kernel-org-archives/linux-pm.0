Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233249;
	b=3gb41lEl4tG0+1thPB0kgxLxgfArS+BJ526ldy+RDYOPltOkmQ6ioc+qGDz29lrmaaO2
	 2b6fuHm4LnVebtt1eWbEupuZEc9N9HfsWo0USp6wXAG2gyGBmW55IdLWuLU9bbr5JWDxR
	 wxytuqVaYTavCm1AbC6BTcfdkqptFBusiSJwqxMQzEFkKAP6dQYOxl1EIFwC538T2yARu
	 Sv8ipxgXDtdDNDtcpZT97kp+cMySYhdWluxmlB2V3qZUgAN+zQ1Uu/NzrVfUDTpd87Wz7
	 W0SWEXCkLCoPftWcBWSWjlko1NsTLlocLA80U7/Bh1mIwOH3tMANSUBNSPCIr0YwKyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
	b=IJ5J8PouWciPaIMMJB2Ur/qS7AFLTAdjeJQxMclAaTHZH0TnHw+x12CWgpR47gCOZKq2
	 2dui2S1WRx60hWLmKVF0jeU3Mp3a89psydQkTLMOrK10G+Y9tM/9LTCE04W+NTuI43q/W
	 1ScSGuup35AXxqNdCao9ydd0JDJJrtt9NwMph3qGxfOPFieawfFT/9dbRYlfAUvgVHx3c
	 J3uPKImmS9nOO1fpgLyOuNXqU+ky9iDU0RXIyE3iUVYVYGoDi2rBxfo9z7U76zqnphVFz
	 vtBPl+vW0PBvTzY5apdWfQz4xbPFseqp/21vEX2oZXZ6v0qxoHFbokkXR5WTi+JiAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qpb+J2cI;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0D5606A6AD
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 07:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0D5606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qpb+J2cI
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559930c761so406375466b.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 23:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233241; x=1797838041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=Qpb+J2cIFPMlv/24JGc2SXUT06d20TDMTGTyujjlB4Ab9bOfHNWXQZpqgsXCzf2eFx
         LDMgGwKnTBIXymtb3o1ArXlPV/eXjmPNITbMw2AclAFZtc2Mv1I9A6d0P948CCtDXSpd
         qGFVivDfedRNw6FDUJHLJDomYxrMUJ1pY6r9wVqvSZ8Xdp7br8tUlJF4e0br6E6HeC1v
         HrDMUwkADzQ2AM093pX6k9NlfEfjCyuL/qG5nA92ZHqj8BQ5WReGz3IhyTHCF6hkFvi1
         aQN+GfhYQ3VJ4k4hcsqc0SmcXhg/TvU0/qRaQdVPlvq660I0dbNMvO0uPjxFpymN2TvZ
         fmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233241; x=1797838041;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=CrzNX9euSr/re+DwqAIN0Wa2iMRQYhP5AZ6qfHhJC9lNOg2fwU2Kqm1Zv+n1fxm0+M
         WwnTVV7E6BMeccC8828HfVkPgjpaEFqDgJ73N/Yc/zc2BnvPksGgjKpTe828e+7tscZa
         tUS8B5eGvEguucbrgRKMAGWVGFByc5gXHGP1pjPiKJpzhgeFeZnwfRCCTR9We3q3m3ce
         heNhNwfJ1+kdqUgH24uwo2C3I25I7ESUuRDCekmtYmw+np/2+alzNFfkV7FbFAftksyf
         C4Qyp3f9jdXiZWZybgJeUFwcX59HWSUKGIWCWyVM+hCpEPbGkvd3mNz/o3+/KdC0q1AG
         NfFQ==
X-Forwarded-Encrypted: i=1; AL+hErFWPF6Vwu9E+QuXa8LAT4qLhN6gQOxXbTjK0+OSjvMlz/fgK8PPgn9fax6MIPKYJAtl7fhLDoKtvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdzJCaf5Cj4CsTUaXiYaskb04uGHy2lMGYEDniSuB0DX3QBqyZ
	wfkqyF5TqH1+2XsfdF+gJqYCBjVNqlEzq6aTYTAyut/dLlZG4usQqk7n
X-Gm-Gg: AZFdTZeCfhnSv4FtvTNohF+gW1eO4iNgKmZyrEKcFUhLOLHQ4q2M2fbXXcIHfHl9T5O
	9Hl8kcpUYpyn+PnbEyHv9r+3SV3PCuychmjNbkwVK1yUVZU9aVJxIueIs7BBX0ARKHPxcZ/js5d
	YVhdQZYRUxUIBYi/jfMh8GLjfcqmc2mVj8k3n/PmfFDli8Y4prkSLu0Bkm9oZeGZJ4BViUNCopy
	Ojt+MUHF9f3IEgVZNlAfrLNXYAP4bDKYjzlLHXiDSQwN+x1nhu3qVmKeXjCsbtzQt2LoCdvZgpa
	ImPRp8/CoQfPZNk36h6gczhZa7GkBuATGV1m6L+0/4olG4uVcD7II8ZIEoBM7BCLFFL+uK+EzQR
	5LIaYCS1ut2buQFXeB4jK3NOixPYgRQDGd/hDLBq7znuv9ZDNEM2VS95N+apn4nDvA/rb6kIyZU
	H7XKJj6Bcu8aDPYDVcwkRp6mgimscO1am/kcydbL5oZ5F2nMhEGeJc/aQ5MfVJOLovUieIt9hhI
	Twx2dwDtUL/zOYbJ1DWgmlSGKkPR1Qyi78+oYBm7n8tTPpcXv0W1QtquKL0WIAzypiE44DP1iBX
	e7Ff/4ZOlk0oEsRxDE1F1t3WkEo=
X-Received: by 2002:a17:907:96ab:b0:c49:b393:f1ab with SMTP id a640c23a62f3a-c55f3869a74mr301052866b.30.1797233241238;
        Sun, 13 Dec 2026 23:27:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601807377sm142505466b.78.2026.12.13.23.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:16 +0100
Message-ID: <20261214072718.2754386-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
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

Hi Jie,

On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> I have something similar, but completely clean room, not sure if
> disassembly is going to be a problem.

It is not a two-team clean room. I read the disassembly of wl.ko and
compared with register dumps of the running vendor driver. I did not
use vendor source code. If this is a problem for upstream, I want to
know it early, so maintainers please say so.

> Very big patch, recommend splitting it into:
>
> 1. pmb support
> 2. bcma support
> 3. small wifi driver.

Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
binding), and the driver as RFC with the DT nodes.

> - I have set of patches in
> https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869

I looked at them. We fix the same three things (revision >= 128, slave
port at 0, window translation), only the code is different. Mine also
resets the second master wrapper and pulses FGC for d11 rev 128-132,
the 802.11 core needs both here. Two bcma series for the same fix make
no sense. Do you plan to send yours to wireless-next soon? Then I can
rebase on yours and send only the wrapper and FGC parts on top.
Otherwise I send mine and Cc you. Which way do you prefer?

For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
so I keep the mainline one unless the pmdomain people want something
else.

> Naming wise, it doesn't use brcmutil and the structure looks very
> b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> change the name to b67 like b43?

Fine with me, I have no strong opinion. I keep brcmax for v2 and
rename/move it when Arend or Johannes say where it should go.

Thanks,
Wadim
