Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796837849;
	b=rvs5ea5sFrgxj+iCB8cbtl/9UpDnMb+rHcO4ZDsLZVCxubSFtue4TARUAMtlWPqiSPdG
	 oM7+oW5pAmwI0lW4R2HNa+TX36dS4OQyZK0qH+ImEmGPio2u4zKJ+l1vP93AvpLl/k4Hp
	 mv0xbvkZ7sNM3rfA54hV/AWsPCd4B9Hxn62uon5UPqn0dTaJS2gsh9Q2rKa4JPih9VMQR
	 u53nSpmlbO5/ESDrRaLfGTNXnTTkcxW2pL+qdQ6s7edKDHVq6T6Hz7S3/AN9LdpPHCFvD
	 mVNjUkD+KD5ki2XjlpwZUs7LWD4ENnv6hvoPylxL+qSc1qtHeuwF/rTP6RrGdY3ZIfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=1szxrliWrLh19Ogac3CPYKTtztOe45hFmB1bueqFF54=;
	b=P1f3xks5fCm6MIDQUH61Hf+85P1hYBBdd0I6n2WqXidZXIE1/wtSjPNhngDAjVjPxzta
	 uMvunwK8LrnzBVowl8/InJTdwHoBOT0Uh5AZ3lmbSPf9gtHHesT6SQyslEuac6d+/v4j0
	 uP7d+oXc5iWVgH/1VtKralVPlh4H1q7Wl4YCHpyIjzh+3Js28GyMyizp4tW4zuBQX1Mik
	 p8tnE0UNetSNhtJagfJBcOcmhWosDNnRBiv+22K940AR34Iyly7FVQl0Rrxxed4+enTif
	 XuBsptZKI8fnh6oYVXYzxKS6xSi8e7ioiCDrJreYKZf7vUEs//mQpgDuQlvDL4MaV3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdi4r0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3368E606A32D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 17:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3368E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMdi4r0q
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1972339a12.2
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 09:37:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796837847; cv=none;
        d=google.com; s=arc-20260327;
        b=BFw0GC4OmLR3NTBt8HMTIlegjNeP+oUF9ZvuWIc8lmeeYjHGtQ5xqu1uGmCC7rE/1a
         dAi5Xu6lgW55zkYkPpsGjanNjHHkWsnjpQnIlrJjAuNMdX7c1hnfw/vNsthWpOjP8Eq0
         qIJ9aOtH3psr6tFp/fa6nFghzjpMIP3A42E9j1oEPvOWx6L7XAVZmv2G7SgoIUY187gP
         hcZLkDFViKVouxd8mzFJ6FUlBykGgeuAafylQ8jotHpG4fLmbwQV+m7zbKm17yio30ZW
         liww7iOeRbF627yCaW9vv0HE5kshRBTRy7hTV454QQIYA5oRnBRZlX/4XkxwdSMk2m28
         f8KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1szxrliWrLh19Ogac3CPYKTtztOe45hFmB1bueqFF54=;
        fh=iV4Fi3PD8pcwtWLGhYsHjrslCsFN11onT53N9RLP8g8=;
        b=bCrcdqNtNc+cJqPWiosmhMdy6TWdlGCNuH26yvUl2lpJV7ncvISk/2jSV8w/OLvfkP
         Mc5Z87/r2A8vF+/ZMqdZ+h93ylVW8Bx7fyravvHLokAvvVmjnyy2qTLXML+N0kuo9igY
         9ECGtbaOHBu4d42sHHLuiE5W0X4UlC8Xrq8SxV1gVhFMFdECoC2rtdPO9jPm9fvMFBlg
         bBukJv6Y9SnhXrlMcdNlClQiliV2a8YXCpi1E/uvZdXeE3frUDxJJ2ntH2y2hwL1hVoJ
         2ue/5dIR0pQGpNLJluTD7NoRvDP5AJLfq2aYuTNioFySQZMY6RB9cARMQ2b6gHaw9Iw3
         Y9Pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837847; x=1797442647; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1szxrliWrLh19Ogac3CPYKTtztOe45hFmB1bueqFF54=;
        b=eMdi4r0qMhyHdR/2R/o/qR3yiAd9Z0ZHFK/CEvnTFYfODqP4b1ljQYudfQjUj9smjz
         K10kK7sIQ2IUb+XZIRt+6C8ryX3v5FxxceWvvyM5T7e5K2l5WFXSTGtRTcwVjs9v7LsT
         /VBNJXryLMSWVxcA0rrswgQ0Zz0ONrpDMlzSoH4E9VGetey070dC45GlGbXJOY+Sa6KC
         DydWHarI/TWp9e+GiDnT3O8bUNC2LsoLuJYN/LLD94TUiLEbQOQEEPI5DxjvNF0hZwjF
         xnY6lY0UeoXbzj6wb+CFR/9sDzQD1GDV7bk338wvkxZJAxOEfQirSU6PLp3CU2RmzIFj
         Y8qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837847; x=1797442647;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1szxrliWrLh19Ogac3CPYKTtztOe45hFmB1bueqFF54=;
        b=cnM+Lvf6tTCXQLPAnw3Xxy4rRABqkruuI2kqV616zUsY3SHHxv8342G4zkKNmEUuEO
         bvQe3PppfpzFLgJ0SFeOtr8TL2xvbsSZ250lnfVN9YUsQJ9AWgd0vG+/JghWpJVeVzif
         lsmbxDiF9TX62ndaNtEfsWlylZnxKvAOdhYLBezyi7hfywpyhomsXwKLmgRhs8Rlg0Cy
         N9w/tIuQ2FXM9aXcaa2BHQif84YaHGxpOSXNIWn9C/72D/+fGweE62TcWGdBV3SRPm2B
         UDU4/EjqHEnm3nuxrEL6DQ8zsRaHnA77+OAq3W4wTIgyNGe5uTdmI5lXYZORfhMih0LI
         n8SQ==
X-Gm-Message-State: AB4q+uHlMGlQqLuJnXve7Ory9DR663b9m9xnHSch8viR8vl2HypigLmz
	4T00D0To4pGoHKgV/G22uNHin2MHPAp/JvC8E8Xd7Gxa8/Irf+z3PPybszLo4H+7w/TI5nRdBvC
	Xdu5DZys+uLIan9Z1R9xd9NMxWZkfVtlBc8NeQOY4Ow==
X-Gm-Gg: AZFdTZesOuFjuKWLQBwNenubuEjiTMx9E9iK4tdlMM5VKUhQVORZ7I5UPMLdOhSuqi4
	Qz1GaEKpLlt0iQlP4+hTvRK0z4EVJbZl5X3+5xHksuLXXnIboXkVmtXzJy/uF+3Glb21mOUtbV7
	NBvOwE9sPr3rp5eywILFugrY2bIwA5VR0S4Nmu/4+n8Oh1r7Fth0B7VP3dFf9lyimNBpdpMsdHe
	nNN9kjeql5U4jbpxSV/OWR+clVk1MfX3kjzD4nwNHCfMizr6OY5BgzJv5TpBuBHYCfEOAqt/Pck
	kFS3stO6D/ko53wSaIzFGwcxq1AIKCVtLKWC/pJnSea68Z0K0YlVWs7tnNF2OthpuI5fFWJPcKr
	EYQr5fFzlls4oFggfXDBTjxY/qro071XQiaF2
X-Received: by 2002:a05:6402:51d0:b0:6bb:57f0:6912 with SMTP id
 4fb4d7f45d1cf-6be65f765aamr2125993a12.41.1796837847248; Wed, 09 Dec 2026
 09:37:27 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: James Owen <jstanthrguy@gmail.com>
Date: Wed, 9 Dec 2026 09:37:15 -0800
X-Gm-Features: Aa3M54oiNqIChmUIPn6XFK2lppAjVjVJGRsZg4t8Z3D2oHMc9deTWqLzi8BsAkk
Message-ID: <CAPVOf4E0pY=8dOSxJcE2Xa=W_ETxMroE60F7xmVWtZX46NDB-w@mail.gmail.com>
Subject: thermal: int3403: Coral Chromebook charger cooling-state feedback discrepancy
To: linux-pm@vger.kernel.org
Cc: daniel.lezcano@kernel.org, rui.zhang@intel.com, lukasz.luba@arm.com
Content-Type: text/plain; charset="UTF-8"

Hello,

I am seeking technical guidance concerning an ACPI charger
cooling-state feedback discrepancy reproduced on an ASUS C423NA
Chromebook running Linux.

Tested environment:

- Google Rabbid rev5 / Coral
- coreboot MrChromebox-2609.3
- Ubuntu 26.04.1 LTS
- Linux 7.0.0-48-generic
- thermald 2.5.11-0ubuntu1.1

Following AC reconnection, the battery could remain subject to an
approximately 512 mA charging restriction despite successful USB-PD
negotiation and normal operating temperatures.

Examination of the deployed ACPI implementation established that PPPC
returns a state derived from ACEX, whereas SPPC applies a restriction
through the EC CHGS method.

During the reproduced failure:

- PPPC returned state 0 on AC.
- The EC CHGL field retained control value 8.
- The native PPSS table maps control value 8 to cooling state 3.
- thermald consequently received feedback inconsistent with the
retained charging restriction.

A narrowly platform-gated reference implementation obtains the actual
restriction from CHGL and translates it through the native PPSS
control mapping. The existing setter and thermal thresholds remain
unchanged.

Two temporary driver trials using stock thermald produced 400/400
matching timed feedback observations. The existing controller
autonomously released the retained restriction, restoring ordinary
charging.

A subsequent installed driver and companion thermald correction
survived reboot, AC transitions and overnight operation.

The PPPC/SPPC driver mechanism remains present in the inspected
upstream source at commit:

b83b037f934ea2bca81cc159e11e6814bb435ac7

The reference patch applies to this source, but the newer kernel has
not been physically tested.

Technical report, source diffs and anonymized measurement data:

https://github.com/Jstanthrguy/coral-charging-feedback

Related discussions:

https://forum.chrultrabook.com/t/9288

https://github.com/MrChromebox/firmware/issues/417#issuecomment-7559222060

https://github.com/intel/thermal_daemon/issues/651

My principal question is whether the appropriate correction is a
firmware-side adjustment to the ACPI interface or a narrowly scoped
kernel compatibility correction.

This is a request for technical guidance, not a merge-ready patch
submission. Physical elevated-temperature behavior and other platforms
remain unqualified.

ChatGPT was used to assist with source investigation, implementation,
offline test development and evidence analysis. Attended physical
tests were conducted on my own hardware.

Thank you for your consideration.
