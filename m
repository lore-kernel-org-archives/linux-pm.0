Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012581;
	b=MXIskWFCYgILu35gSNXRD7ZkXYHnaqmDKsxxc1hcuLj1OyUUAnwkFnsUQ+1CEceQR/A3
	 YbOLHutYBjez41XAWOvE5qN98gJnWgRn/qUMXQyrfbSCcTyHaYAtEKuwc6PApL9PUiMuR
	 8wG8T3XM7MVB6kwo3M6J2rQJJxWJvjTVH9L3SRBE/+TILK1tP71sFB2azxRcJHqvtLhFv
	 sIL81iBoTtomLY4hXek+YszFold4v7T2kmZ3MKiQbMfJqLhQhY+q8Z81Z9Y5yEmMX0T/C
	 9y7rnSXN7tbGQUMYnLkgrLhAF4vi3CpYLu5APkPQVnTHm925vWmDZSrUNLeBHdq9hBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
	b=iu0daAFsFQNiUYBBIPNo328ZTRpOCzQekn+Idxml+c/HNTAktI0HN0iGbnCcCHYduW6N
	 hYh3gnyxvWjZ3OQkoHyNjUrynlfJEzIJZq+fyK+khqycn2rVqpDMHlxNmvRybU+cvT1UF
	 b7eYWdoXAyRAsdLgoEBeNMRMA9UhFL4ZqGlvSizy3n3zOcj59CSm5Vv1sSiOg/7TFQm3a
	 zQI7GhP2Q2KnJrr2zHGfI3joXfXCZi/zyu7sfzsns3egGvjlRbAZI6GGwtonARwVi8cZY
	 SnDFhFNrzQ9R6DxxXzMmTBP0l4VWJfWSricZICN/msn90pXG4US+DaK1XVaYuDeeYnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6FA606A334
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6FA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so2478667a12.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012579; cv=none;
        d=google.com; s=arc-20260327;
        b=W0/+meXYQabrOxquU4McefVtj2tfhl2bte+TQHkgC42LieJAacwyh6Jf3j/AHkQrGw
         HRIlClJKYIbdhj3PVCP9F4L3cICjbaw1gsoOV+VD77F7wCWcRODUZdMDTWwvEWcX5pzy
         47eohIjKrYibpSBy5hqxY8gdajNlXPHqNf7Ps939netmOA9Z8UuTEQA5zA9SRtw6TaxH
         AUWaByOk5TkhrO7h2qSTnrfYBYjmkasNDlTQJ4CTR5lfw0r8D+0+29ZeDdrBH+mf3giK
         AlgFnqypeVwsGcEc/EfNHym7go/dFXAOrrLUbbpVe7uayQ6gM2+kC3BMxmd3H1KdaYBk
         zEkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        fh=Dz17VALkAKIC2ojo/JgYuVNSshVITbK16DgJ/4+m/AY=;
        b=Cgjs81ot8ptzHASOQJt0N/v+esD6wO4jhj5vPFMTk3/wjNk1A0VSjxNjZ2I7fh/cXB
         u8eNoVFkiQ2i9SG4i1SrQGnqlTXywue2BneqL2hPcx4z73cQGJR8FC1oPhBaMa6jpL7K
         j2Lydp5AyXrs0EiP13nN8GDJoSkOa2eBsM0VQHJWULx2T/LmugQgvcNuC4fd0xF6HtL/
         gVuIMJOxPOJNCSqJnl4ZMBo5f1CwzdExMRHx1vQTZQK6CXi/3KL8+NF3DY7Rvk5hUfcs
         JpekPxQnXNPbrVA3Y3WFTM1Fk3JQS94Eq1Px91KIE2PJYVM4WVP6bc5LcSSv8+5sBqrZ
         JUhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012579; x=1798617379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=q+ADebsLwBK6zFff2/9Uq8wnvP8OIME+QisWaWUH56ho25CgiPlb5TWAG18NlLaeAr
         +ua8IoZaOxazxXnCWBcGnESvSpgaSMs4F89rLopwPwhLNIP98CUc6wDS8ki+fiznuDpq
         VhvVJAuVwUbf2m7QoVyf/XEFaktBVTjaVHNlz1SoIC7kXR0OqUbnTd5RuxAwx0dLyDPx
         dwsoo+LHMvzMBeydkfvMvHP/Mdr/HlD/YVNTeNTLHu6oItSg0Uv+MIuhy+bCYhdbnx0g
         Nuw3UDi1bgPlOtCk/0ubgjUqxFf934+GPF+EtOU0mJc1remNYBtNkXD/GKxm6eMkEp1l
         QMxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012579; x=1798617379;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=eaTbvQiUTKNmBUxTaufis2S9x11y22MNLL/B3WPu4/ye+3nUzGy6CpvD6a2CUmSXKr
         nEFpFmJq3RQEIA2tmt345+H6f2YpyuyZeo96GlZxCQaL4/yuT8GaQLm8/ZeXucY6QdJL
         EzzK3kq1CtbudkE+3+oVtlKz5JE/5ktlQI/iaA2yXzLSmO61do6d2iQp4scESGWQGOn0
         dLVCCQvx02TgiAL09f+pQGERYheQT6qzOJ1q2LYSfkQ6g/PWv6eIcBKHqdHqTPMsDvuX
         O5NMzYPiRZZEEPxDkndpGS66gJjFpLRGuCsgRlVIpERerqYB2keH9054odELQPPrqM+X
         uctA==
X-Forwarded-Encrypted: i=1; AL+hErGJ5p1qqlWcMYTIjDbvoPJ0cPfs4fjZCiynr3wDXvZ1BdKXuqxZeIdExaahGdaN9lRkDfzCHbP3LQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPlNpS2CGLSrpyaOT+3+lMOEuUeqvFzyf+DNwBi0huaK7BzNZw
	fiFEva3Vz5ZZak3UawEwDM2tp0RwfAUHguOuByD4tcRg7/x9GUXRoHTpvrL+LBujZ412Kuq06yh
	puSEBRLnYJR3PA5iFNsQm2D+DrQ8IgDA=
X-Gm-Gg: AZFdTZeR6cFcArLCGyCc4U244aQx2aAcgmuLIFyVxQbJm1zONv0Hpj882ZeY6m58W3X
	APfXC1RfgmfQlecKkW04f54ttSKE+7qsArPCf8dIi2gUNjoo2zifw/ijmAhJU7oxE+sG0cYA5Ko
	N/B097D0++6pbkU39iLc0+s8zn16BnnB5DlUEk+2FANc6+ZNTz86H5ktYsSn4swLyFZVAYd+4lc
	bKEev6lCz+X+h1egwHM1liyMAcQtzo32wJs1DtqLsVluxRnNGWVn65xv7vHgurLD3RDsYCFhWAP
	sZza/J2LoomaabZL9gTFOPKfc0hY4L9PE5U4UFjbC5qxlhs/15yOnGFzo42097in9Tioxcggf9G
	t0engj6oWeHAPW7BPfrGHm3RnDHOaBJU3Wi05wc8iQAh0+Cu6zLy4auxIoE+7qNmfZRoKmradCi
	tGLGbQP3uefCRPre/61eYXhPgMxR1sz6TKKJOcIhNcuzcLg1zN0gO7XIwi6Ueg0WjLMB91nF/ZS
	laWzguDDQ71OjgSEojyWmNL+Lg1PT8/oWD9MEE+MhVI3IwBsdzNyLhb2T1MSZXsEumSvaqV6nEH
	gwPxLA==
X-Received: by 2002:a05:6402:1d4e:b0:6d1:98ef:50ee with SMTP id
 4fb4d7f45d1cf-6d2ffda386cmr2948420a12.34.1798012579186; Tue, 22 Dec 2026
 23:56:19 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:56:16 +0900
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:56:16 +0900
X-Gm-Features: Aa3M54rBp2iDbxdQM28SqBrLXMSsxoMZG2LAfiG4A9_01zRc02k7_dp74wUK6OI
Message-ID: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
Subject: [PATCH v3 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

Changes in v3:
 - Resend the whole series with a MIME-safe client: in v2, patch 1/2
   arrived with its "diff --git" line wrapped by the mail client and
   2/2 never reached the list. No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

v2 was prepared with the help of an AI coding assistant; the submitter
reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
