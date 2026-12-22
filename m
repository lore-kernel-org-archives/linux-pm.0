Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797915137;
	b=QCmBGSuPWSqbVje0PH4F5mCNF1roKOfmc3vJuhQrV/fVkcWkaXKQt6CN2A0Q5D73IiHh
	 ejNFp3ld3g5TByCaNUoW/SiVayvcAmL+tKRH93gT1tLnA2z/ylyGTN6EcGImVCuxQ2X/3
	 LTU1uq69FVhR/k/x/20RvugcV422FCMfZJZAvuVOldDgCFyMfbgkkAFa6JLSLxtOyULlk
	 BKqrB0EY/qHIeWNwJS7vXdHjlzKP8XzuyrHs/cKq4NluwZE8soJI0w6ZXNqjkekfR+UoP
	 jG7okjMAN19DCyLGPcr1WGNroka18GimFh3JqS5qmGrisGG/R5QX+lmDjNJ4wnkf3tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
	b=pXAxXLJrL49SgdnDg1ACI0wdGSWLyh7mW8/AhNsTsFfQ3qhQq7wxrt93pK4Qt91/52OQ
	 XmXYd4YlErvfRWhPIewoCC2/TBWIZcD02Tf0RgTSIo2q7uPIzIjYR1lbpF3KFP3H15g6Y
	 QEaxDs1ifto2gdz4c5dC6NtnD8Rq8sYbMSfwEsNo2PEu3Da+5ISfR/QhhRmkewBb2Akuy
	 jU6vjkqIbFI9CXT/+MJDNwJ+wCKrmj/rcjNvXgVcPbsmD/bja7I5WSMcF1RyM+lUGxNy7
	 EHHjK7OV8BxY35IVGTpywez4dJzKZuvWPgtAdMmGVD3ROHqcUP6Q8L3YIJG23SELffA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd;
	arc=fail smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD220606A334
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD220606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so483903a12.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 20:52:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915135; cv=none;
        d=google.com; s=arc-20260327;
        b=LXHUXFd8r4rN1NQvrJdAAybCU3aZHxM+dbpa6O880GhJX3jO1YqVXcANamIQ6WHG5O
         X2FauRZ4K4HL/XakPT9pJGn2EE3hh06YdMkGB13qoWGqLxVH+/dbj5J+hW0Oqen2LDny
         pOuR+lkjxgYUCNdGMFHXyxDb4G+PMTL7swqsbIvBX6PiSIk8NIp6xO4dmjEQV0HHs4XZ
         IBRnO23SUOvSIBYoxycqduo8XLkiEb91DCJBtJp6Zh9onMCf9hA/FsB0VlJZ2sWpGjL7
         B0Big1JuM/T3u1ToDnpDhaFSR6e71ZZYhKYrL903GNNVQG8Py+RP1Mceoxxhk6kjzx+c
         tW/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        fh=64pEm1ZO7IUgkq6z03ivePDseIJ4/AwJSWeQr9cvYh0=;
        b=ZSxUE6UIutegGEIAWRAvOrWUu83w1kJ2p1UbeYcBcYyZ9HonWOcYFDzQSJAaAkpbNV
         mt7IoC5Z3Dr4z+TzKMVMmxprBsnfGYoewjebp6FUaGC3ENo1QIxm9xGhGuOEY5Kov/eC
         l5Qh7FqNSOUwfrXo2nBLRcexWq+9/oa4vvwtJBmo05Gtu0kjw3iMr9QoIZyXQoKlpXmN
         8u9clAknsOeq5x0An4GSVsQQmydK3MnnHVy5ZZAXgqQReV0s4XjtWvBj+dKknHEaOm9r
         3OUY3TzXDMRzDsnApDypNm7t/ODWtrQpT/pWhvRe54FIJnrDsEGtx5wl0yx/9MRw4HXD
         O93A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915135; x=1798519935; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=z8an1zqdfuFEPTWxoYk0/I1OMGNOneKVTBo8twoaRkZ3JcWNcAO7uJEYqmrn+w/xhO
         a9bamtQON9lYpIAMTqs39NlPl1iA8iG4LKI6evHDf3qF8P/Y+ha7bs0VfgUV1/i+610M
         9Ete+LrnOPsfsR1JYhiL9J04jyoXvFR5Ej8yDa7eny3EZLq90JrHfarOaly6gTjGqdK4
         zo5jd1LpIWHthixlCHaP9gIl9tFIBn8FyT0GjwKOPH/MQw/0Iwze6cgTXfGng9cBDBoP
         u+hvU3n+1vPDkbddvxMjfIiN20gMai/oM8JC1wFg5FqOZ6FecVSwlUqfcihe9K4Lx6BE
         w3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915135; x=1798519935;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=Oin+RNiBHk5AfhUN5ph5XM/oyg/P+9bR3MCiUCpm9nlij5du672LgoCrnQ/rBPHfvO
         tWpberrFZvqfbvQDTyd+gfQfKgCdf/q6yNeLbUMRRPTC6tboVtz7GaB6hV9HmRegDqQe
         6Y/Z53/ti6uc6MioD75zDUKH9sM8WkgQZQikGrYdmwl3rPZaAMIRmbS++7p/uK5HCOA8
         xTICHhQZ8i8GUfoQhyoL0GAGpvGRoC9qHT/nSzG6uoiCL3zWKSQehPC/zTooNkngy3aR
         YMMZHVB1kzjkIyEfEMXwS4/Cy4FJArmA83obqHh0Sip7YNLO+eioQv2dYYTpfg5jQe5E
         9Yvw==
X-Forwarded-Encrypted: i=1; AL+hErFRR6KCwk+8Io25UW4heCYEjnoxiUQSsO7e4SyIwTIU0uVPIoU7miCN05FZ6ReCKwPnCjgeRYMq6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuS+CHF5bp8c8aDGlJNtrzZBD+9soiLbvUsU+khANm0wx1CXY1
	TFoSdLqMurtkL7OUWCxUjqGglHDFp6vNCcb+drq6Pm2q8K+FA+ctMrNrK8egnx7sJBqJaUmqYzT
	1ygoWa5ox3RJPvkQTVclwt0B4gnW+TPUTcwqju2A=
X-Gm-Gg: AZFdTZezwzfI9GcQtab381a1CqS0rdMmiRTFjW3hV5tg9HUZMsiPTYCR9U/Io3rc8+J
	ONdfs/1ykLTuP5mGppHSbCSCQQMOw4HvjxsF0Igj+KpWdaxrBquzTLXV9Bwr885o41OsN3L8OxR
	S7NvXnQNb/TGwlpKx1A8e+R+KbRMagd2taj2yU+C+YQ7XqCDh2QRSli0eETZMrDbEtYHxV/7+Rs
	oSbyGH/VGP9aNmktR/ODnedgTPTNyF48SyjCMr81sngtuhR/hsl2pGD+Lc/C5oeND3inNM45+Tt
	5yTv3NFMDHBDxgZ8Vn8Ue/ce2ZW7K9rtU6BjwyFioE+WDueMw9qYGf65DuN33u2zVcT963cVjlh
	l1S7EG8DqHLteZnU3kG1ipmBjMbhrcrPNDTowOe2jFMyclSWSYaIfEn1XLOvhAhFAo5JtAY7zga
	xbdLHhUAjZ7ZHRpp2QM3iXhdjHMp9JpSI6JJyQ0kEYvsbxDsvEdVl24xlwC635vpSR4f6kavLFP
	QHIGc3ZF41Ffo+s+isRcyf9lEcTHe5aWs7UvUGVySZ93JLZCMVHV+cuB+BUeX1yxW1KzzsYY5iI
	raKupBNPhgopd/eJCj6293Mns38=
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id
 4fb4d7f45d1cf-6d30083c55amr407575a12.40.1797915134960; Mon, 21 Dec 2026
 20:52:14 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:14 -0800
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
Date: Mon, 21 Dec 2026 20:52:14 -0800
X-Gm-Features: Aa3M54qEARq-S_GsbLB95anEvIJjfaD-KXSdYQnZp1pxWk6FvgmIn743cEcTRUM
Message-ID: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Subject: [PATCH 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The charger firmware on OnePlus/OPLUS SM8550 boards requires the AP to
set vendor USB properties 17 (OTG AP enable) and 24 (VBUS regulator
enable) before OTG host mode works.

Property 17 is set when the charger service comes up. Property 24 follows
the charger firmware's BC_OTG_ENABLE/BC_OTG_DISABLE notifications, and
its last requested state is replayed after service_up so an early
notification is not lost.

The requirement was verified on a OnePlus 11 (SM8550, salami): after the
AP sets properties 17 and 24 and the port is in host mode, a USB mass
storage device (058f:6387) enumerates; without the VBUS property, UCSI
reports host/source but no device enumerates.

The sequence is board-specific, so the first patch documents a boolean
qcom,oplus-otg-properties property on the pmic-glink device and the
second patch implements the quirk in qcom_battmgr. Boards that do not
declare the property are unaffected.

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  6 ++
 drivers/power/supply/qcom_battmgr.c           | 94 ++++++++++++++++++-
 2 files changed, 98 insertions(+), 2 deletions(-)

-- 
2.56.1
