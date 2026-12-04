Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355498;
	b=g1vEYBRYFxiJsUHrvdgre/6A1wKViC0b+ojxI3uuA6fWvdFfsc458R8dlJggPNRQpo+x
	 HbMNi+2llpTcgzIicqRR8Ev4qvb1NK0ug2nmHEAFPVhK+b/uU8UfM4YFI1rnznSuVrDBQ
	 dVR1VfsS5awHceCmVAsS8j217AyOMOtvOths2oGTATYVR0Jo/7fEGbnWVeJfcZlCthCaC
	 MJj1Cz4pflfnTZsoaDA0DXHdjYziSACvtNKiRjBOyxsSQrkcBUGTjnJV09DltU5CXOYlv
	 X0fZ9GTui1gwkzKH9bBOzJfJhiiO2F3Y6/NFGJBtjnBkxGE+gZ6A+LfP5YG+O1rNbXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
	b=Ay0KNH5iyQVFQtNbvehH+ncmmPR6HNR4/tD13iMYbI7SXXHYp9g5QGaFPPd/NtXSoh8p
	 yFnMqtHeid8epxlu1rVIevODV5AGr9ziqtIdVXjGvstOQF9M+VRpEUg0Z5MmbkBs7m3P0
	 Rc24OBdO3Pfw0RMqQ0CupNXSbLBVwodUjX0fnlENjnR/Me3TaUUXRGU9EywJ5LKOKlTlD
	 wxWm1dBReyj0YMsQAxld6q40SQ5FQHRQc27sMAVLdGwIBx/JlnOLF7/jWl50LS5+0j22I
	 DQ3AsNXblqNEySCX6s1dOaiHRc1zB05gjV7MrO/IPU153j/Dq0ji5787hUFH5kwamjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSAhDEac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E55F606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 03:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E55F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSAhDEac
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc53938a8fso398378137.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 19:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355497; cv=none;
        d=google.com; s=arc-20260327;
        b=UVCcJL+u/v/5kG6NbCzED8pRD8HfVZv9sI1tBWn+GorIYguFpKYC0pZa6znQBRKjdm
         maJH1rXaghwwrZK7LAGnhmftQxY7YKIZMEtlw4Nmg8FUbt24EF2Xpu9bQa2XQiVztxg4
         W3Zi4x2WV8pMqXwfTnKwUq4ZVhdNP8rwBL9E8CmmS2q+VhTDcsYAPT+HokQ80vSB4g+W
         yYJpfDGAAu7V+NZUcAqcSoVZX/xe+YNnPPtvjtCQ+ffrc4Y0AQwBTqSgLZ+nK+PdMVVZ
         4+eseo8QyO8s0JNL4xyK+c65ISoZ+i+SMxFQXr4kBv/nnmwfyXQNuG9Ap/7iPMEiwH08
         g9ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
        fh=nZi31EF5mF+xaeM9E4KwUXVmpG3sFqhTDb0dWMWhaZE=;
        b=megc2fRONDhFy26cOjSQNBKFmyi+hs5xWlsJLS3Cbm7B5YWv0Aj2ZZ8xkHYotyXJ4p
         ACtK68M5/LYrY0n9rSPyON/WwNSGk8s931jyUUHj0vA/Pu0vbHBWzhBI8hn3SeejuTsj
         9bUlRdNhrAQ+Y5CRPMMD00HKnbqoxpWf71yBaws42RkBxK6u9Q0b/Q/1VMPLOvf+yNIa
         Ui3lV91d7KoIspnKoi0Z/wOy//WIiNGy9ZA1Fx/+54E0mUJ8CF451SfSaDIgPeXjWcTD
         Z/RJNw4DFlka28GlcjL4Cgm2vsogQ53o4adHxl8V4TU/mgYmV1Pr/XLV6zBj/ooeUTns
         djvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355497; x=1796960297; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
        b=nSAhDEaclWIQI/EGK2Ju5fSFaSSbqc2MgYi1OPY+HXV2cXvryZCLZTZaF74nsKQ9NK
         HMvYm9wf1VyE2HNvBK0pJe95WQZkW1VitVTLej33NajjrGexmzj/xlzfhA2mQQaoqN3g
         RvvY1yr6N9itVRFLbsiJDCsxo8SK5yvf9LtaKH4FWeR5/77dXyHFVRdU0rR9k94y146o
         Jh2JMcFzzMusn5oS+BjczKMPGofV5XKud6BrBp/PjVFm8rsHbIh08XlLK7p6UK9UcY0U
         KxW1Tglri7+dkNw2SRngNfBI+7VA4D7pZGXrJMtHUKDWgfpi87PjbfWJjO+BkZoAsbxs
         7pHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355497; x=1796960297;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d4AlNsOGCOMkMKsDoaKKtSBegd9sl2+UN8aTg5jo0tU=;
        b=cHjIFSYWzx7KFglmsEkJs7l1lFpJzOXhyJasWx/URU8LgzDv3xkvEtoyS0U1cxM7iH
         CQbcoyGjie30wtDQvqqjoXxSzUQ3kF6Z9c66Y9AJ5wy61JzrYn6zyciPs64Rg0vXJRps
         UZSe3ZfwLL5HHutDoWwVvxFa6OqwdwiAeNcoCC9N/NZ4X6cR1NvmvUNup/lkjjyQ3an7
         fZE1jU90wbHSkHqLO2Wm0z2IdKymOW5Oi29Ip0nf9/U8iMqiwX4ryetxTvKUaSYA4rZC
         Z/9HwDu1HbpzC29YzBwR+MOKVhZoyB87Ir27CRvXPZN/whYbPMtQIb56fZwsOFfTByLN
         b6Zw==
X-Gm-Message-State: APuU4Z8F6lV5NCcSSfh1AJRzFjvhl7PAJrsrqLcSx+V6hVFTX6YsKaOa
	Z6zyGqwcov0KhwNdTOGruwnWuMTykROJ6lzSalVWv+W9B6JlcqnSL4OUSrD4wEFO2xb6bP4ODkk
	mkr7tGpGWwke6pJilQCndm3A/GUWZWXj70xrYH+T4Pg==
X-Gm-Gg: AZFdTZe5G6pIhwioiF/2N3sfW9QzM+iLkOYxhOGirRZC7xM7Vk4dqfslwy6JxB9vxUf
	dgMmSzs99Pvjul++cgp2q20/ZnfgVPD8T4W6waVttIvOgUyGDv7D4U1nhBpQtmCEJzSKbqkLadD
	3GN/StBTZK9/Kq6jR5NZY0RQpqQhgWWEdv8x2VgTtXnug4DoR6x033bQY3DYh5vspPrOd6UNuUQ
	SKfS+U/ToRhaFdUYOqV09s2tf0x/B/3nucwqeafeFH9th3utXK0tJ2LCEjWwRSO3UAjs950L38n
	a2BHA1iF1Y2T+Vje+uqycentT+3w08vCJG+h1XJgvPtd1fXv4lLDfQKl3ZAYhy8I8Uw6Laum6v7
	EhD6RWRb+GlV89daXmD3KXtMiMlffWGdwwiib0KI=
X-Received: by 2002:a67:e706:0:b0:7c3:2b19:6267 with SMTP id
 ada2fe7eead31-7daec88428cmr446534137.32.1796355497278; Thu, 03 Dec 2026
 19:38:17 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Anggara Putra <anggaraputra87.ap@gmail.com>
Date: Fri, 4 Dec 2026 10:38:08 +0700
X-Gm-Features: Aa3M54oeYLwJOMhgvo2D4orlE7w3rc4CKIAHFo43-OxP4iyRm1fB_SUDc_IaFQc
Message-ID: <CALo22m0A=hEDO3uopK3-gn9LOpJweOPVvPLOFqv=h0G5PkMQPw@mail.gmail.com>
Subject: [PATCH] cpufreq: Allow a terminator after a full-length driver name
To: linux-pm@vger.kernel.org
Cc: rafael@kernel.org, viresh.kumar@linaro.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

"kirkwood-cpufreq" fills all 16 bytes of the driver name. The
scaling_driver attribute formats it with %s, and its 17-byte
output limit leaves room for only 16 characters and the NUL.

Reserve a byte for the driver's name terminator and use sysfs_emit()
to fit the complete name and newline. Governor names keep their
existing size.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: 2a4bd9f0db24 ("cpufreq: kirkwood: Add a cpufreq driver for
Marvell Kirkwood SoCs")
Link: https://github.com/KSPP/linux/issues/374
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The Kirkwood driver and CPUfreq core built for ARM. In the rebuilt
driver object, the 17-byte name field contains "kirkwood-cpufreq"
followed by its terminating NUL.
The scaling_driver attribute was not read on Kirkwood hardware.

 drivers/cpufreq/cpufreq.c | 2 +-
 include/linux/cpufreq.h   | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4332cb1..a6885e1 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -841,7 +841,7 @@
  */
 static ssize_t show_scaling_driver(struct cpufreq_policy *policy, char *buf)
 {
-       return scnprintf(buf, CPUFREQ_NAME_PLEN, "%s\n", cpufreq_driver->name);
+       return sysfs_emit(buf, "%s\n", cpufreq_driver->name);
 }

 /*
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa4..0f6c0f5 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -31,8 +31,6 @@
 #define CPUFREQ_DEFAULT_TRANSITION_LATENCY_NS  NSEC_PER_MSEC

 #define CPUFREQ_NAME_LEN               16
-/* Print length for names. Extra 1 space for accommodating '\n' in prints */
-#define CPUFREQ_NAME_PLEN              (CPUFREQ_NAME_LEN + 1)

 struct cpufreq_governor;

@@ -353,7 +351,7 @@ __ATTR(_name, 0644, show_##_name, store_##_name)


 struct cpufreq_driver {
-       char            name[CPUFREQ_NAME_LEN];
+       char            name[CPUFREQ_NAME_LEN + 1];
        u16             flags;
        void            *driver_data;
