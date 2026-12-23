Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010389;
	b=KJAlWw42QFiwgbX+U1uPVK/X9ZL45zs4HvsiWDwLCVKjxPuZvxsSh4iddGHhPGLjIjHb
	 NsI0T+ld6LbLcjumNnqLSIm4RlAlzb/lfn8UpZvzFHlSkeJCwX+eSVS+/zFPJZNyrEVxy
	 UIslfcPkU9ojhacwbSAS2qRLHDmUeiH0Yye8L74g9lNVwSrgPhE05zRlCMuykIMktuDjH
	 U/vwAhHPQl9psyr/oNT4se8YFDvac2KmbOJOUMn2LYwcplBdXBY3A9IKK3j4CfndEEc94
	 ZUMHnrmlxJ04pM1i7tJDUXEinYwDbIgxbr+ZzJ9Rg7re4TY9BuJtbjBZ1/z2hsoUOqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
	b=lNyLfA1dnJ/iZ5Vj+JppXk3W9X9WhYyHoa7uBLYMTfjtFoIPlhjps+oouNZpHV7eDdke
	 rKs8xi9jfZ66ek4GyxN/q0Y0hJcg1Z+H3Iyzb15KRKxMOklzcu0Us2lHgk6jAMIfN0+U9
	 8TmTAAW5/7yQ73mNWDgvbYXrf6qCNSD1jKuT2ofgFBn+HOMTEdxXYKtXrB/7c3wGkLVmo
	 SZ0jv1ree1R/PM4zvIk6A06t1fYzSYaflqvhgV7RMUsEmGO79vLVWbHgpD6aYt0gHz8XK
	 osBq+WAUGsjYa1L3C1P7/+ifxDtWh4BT/+K4K9A6JCr8BJSLaeehQ9UadUWm7oynx9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1CD606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1912218a12.2
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:19:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010388; cv=none;
        d=google.com; s=arc-20260327;
        b=j3BJ1pUAYCwV09pTogoORkG/GR9VFbUhMcwmjSwvxm7Wzzu33aRfWE6nAVSdxlL71d
         j0D9CyUvVG+hO0iQkQ+3tdDjLkSG3SBFkeJ7qSWyzpg6G0pCrtrCRBJxwNBXMgeHpEua
         DEdsYv36UaHR+w/NTBE7aLI4HCqSO2udk2Cd6gOg9EdF3OStiGSAFpuRdGJhb3/Bo0M6
         sL7h2G21+CqEv46x/Ko8mUwTrx9S25Wx+l+j4+KBwPtMXV5sgNyLXu1HqxNamyuim3n+
         51iBiNhXt3fPR+M4yyMin/rRKSd6kc1+OhRsLBymwN2asNkhri9KIiv8CZM1BEM9yEPG
         LBdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        fh=oUCTW2zJ8Ac8BhmLO1vbt6pBNx3+mUdKKM9e/M2L3Zg=;
        b=jGlQiKSW6TgGUda2X4kFKPMziu1DTCuIgStbmHcI7HvOgD040NV24Y0cFW4iinxxb1
         5bqrZ7FmfO7xhR4aoVOmN+JKcbinYBeYCN+MtKPLfoJd36b5EXCWBuq5qrOMLVIcLblm
         BIc+WLlTr/y8fo3hxFJcIfmCvJtptWePvXsNuReW/le+d/Hm6fxJ2MRPbP3M4RgvGC20
         hacua9bxPJhUIRzaZBbxFCVSWJQ2k0E8ENzJ5vRqC9HbrWSdEPCSSH9PAaQyLX/HmK+f
         SMvgyo19fra+ymlSYE7DFq5RhroWaJwLoYuVMHU2AUkQC5IE1+Ck4+CFEDgiOYbQg+gP
         sM+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010388; x=1798615188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=dqWRV2RxMXbqt7UcSZQ+Z5kt6YMpYMf0S3ro/aXbaapbbDLjVb5d6rLRkY+gynMLYg
         CPlyP7EJQyCxIb7AIidP/iKe6ptDmrpO4XByibJTfGC6uWDCv8hEwz+Kf4ktPEpaJD5r
         j5XMzjfUyVO+7OZGzbyCunbyJWIgyUsxi9hkiS0GN8znGFI4dAeliA4+6cY0VxBVLRQJ
         hBAPdHq8vWr/5N1jM7Ti5zBS3VSPcyGPdga+kW0j1/fEYpATaGpr6ahcw71FgXNmbUWY
         DvXvjDMjX3s95k6IDsgwg5LrDzvqQSpI1dJtr0mXtPIcZgI0ctZfg5JVCCiVinUAultw
         gnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010388; x=1798615188;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=fwLKsUdKoq+LQ7FmKqcZGfBW28LdfZHcFFi3NB/zdgqaJ4VvqTslqfKW8+Ayz+vCe+
         sdxOloLTvab112a9DlPjeiQOaLPfGQ86EfEp/7V43RUpXJNuniIWUKa6/0Opohz9mjoe
         1liUJflH39h/ib9cR+TsNVShqW9D5HbIqSG1/YMjwRYEeZsOvGlemHwFb3NQvonKyN57
         EzEOs0bNvqPy5Rz8A4C6guktr6cLJJboniw8YrKfvw2ys15mjmRMJF8VSbsbc9vdEkxn
         pSipE04Rr6HbgDWQeWCq1B3plNtdEB1oNfpmB4n725QbcqA9g1qg5KefuyTNuOnakEaa
         NSxA==
X-Forwarded-Encrypted: i=1; AL+hErFO0qzgUqN/LIwnAeC/e5KHvLH7jSZeKFgZaYs7ZGHifvZwBSx2aU4fsoSqVAdR/sc79biAEXnHzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZeKMgOpvjkkglbRqrXhp/Csn56xXwXJarnLIgNH5ss0crUKWA
	asrOxM/nyiYjmXRYsn15LJHmg2axqr9hrnMz4pYyDhtootBXkkiVsQCow6LOGbXwT9O7FlZld5I
	kE77GNwRwX/a4SEPd3OEVPbzYYSLMa7PUDNuEnWgvCw==
X-Gm-Gg: AZFdTZfIgAKHFc9bJ9FYwvX1xbvdNKqagyAGZQhlpx14+iPL06ll2yxPfLyAHesyBqP
	XH8KYrIUiVgBBkwxFLqWvtKiGgvqDIrWtYbbgzolUSXzTnClWFSVPmT30USIkXxGf8ym+VPXzDK
	BaK5iJS19Jbn2jupE4FzRxtY9NS/nWgazefKIx/cavDZXN4hYsBRTw1dHVqa7UrcZpohuzFW+Vy
	phpqVoVv13HZ2m9o0YlFcDNau9dz4jOQtSgps+liN2DhSvio8XS01VfRua/9Xkg9/J6cE5jVfq6
	+4SFyTHuot3B0mRGRlPJbbYqI3h5/buc4qrf4D4CWTXp1Cdsd0fpOsvdoLvb1sam1WXpo6nlXA5
	5lmm0Be5UXRMkd/5kiU5SDSfjeRcqrH3LvZfCKEwQJcrtx8p+SsMmREr37ZGaJD+UwxJ8+C33NH
	dl7iNxoNywhgjW0XjcYa5EAo64tQ0bIBRhCVBw1qV+m7OgzxQbjbyZP3HFVEG0AGUQ3GoHAfc/0
	WzO/4bV1n2wKYotUQbUEkSp5g8LQpY82saiS3uZiqhmJ6DqFfM8lY/opdna30gNOzExZB7u/n4n
	8S8vsw==
X-Received: by 2002:a05:6402:c709:20b0:6d1:acb4:fb95 with SMTP id
 4fb4d7f45d1cf-6d300c1a874mr1934998a12.45.1798010387559; Tue, 22 Dec 2026
 23:19:47 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:19:35 +0100
X-Gm-Features: Aa3M54rjyepaoxQl4sGHXwuDgI-8iMJPvBVI2AX9DaIkyIE_W-vy6gvQ_7qhT_E
Message-ID: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
Subject: [PATCH v2 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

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
