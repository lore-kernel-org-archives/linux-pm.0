Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025471;
	b=xsFOfy6cly7u1cZCzHu6AarunnuDJL5TAntd17RIxXbenpzkFt+scRHM3Cfa308oIYLc
	 Cnwt/K+wmcWDxRqHZWUOggv4S677ciERrblZZZNPeVCBlk8JO6FZXaTl7xjYGOAlyBM/k
	 BhCu43WlZ/kbKEkltyqqBTSU4Ga5zVQYCyhMdVjbkcHzo5g2t/IVMjZ/Agdwfqm8P+wvP
	 c75ueThZbiAYvxPBqq8r3S4dd7UTwWmKdC6c6NWbSYgjtnVdHoAEa+eysA8dbpvhnPnlI
	 GXqqK4V6Zj2p85R9AyhQkJB4wDVgzZoRBXBJ89I/Fa+gNHRE1ySr5np1xeVBOtp6CGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lks+i0ksU3eLC+rI/8RsaskPWGd/LGVlSaDXYBq4C9I=;
	b=vAKbia7CqPmHdFQG7uqIwaQ2BrUX3p8yZN2/ZkBLtVv8JlIcmhUcRsiaqk/V2nzjJpQU
	 hONLlxN9LTdm7/uEOLv2tEroRx0fYRIwCNPM3Gt5UTE9bm6byMPxkyljftfiLfSsLTSWL
	 6s35O/33Zn+YAngsPuji0Q6RtMHv3xXO0jBCYISiRDuELmvRT+DPMGdPJmiOgBXGYM0t3
	 Zr3hc62/SAGpo0AR3P5yDaEikAsgoQs+HUuw2Q0pj0JU93CZlPqwYUpyv32fS7d4RIm/r
	 tyqJaNWr7bJc2EfGOpPPgjb3oYsedekOKvBW5IiARvpDHr/NEeIcaBWlLXAtk3XpIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM445RQs;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A45606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 11:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM445RQs
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so17372275e9.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 03:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025469; x=1798630269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lks+i0ksU3eLC+rI/8RsaskPWGd/LGVlSaDXYBq4C9I=;
        b=JM445RQsbH7etJRC5+EMBihtme6a2CnmgiGO++t3r+++IOxuPd7SLewLXPxb4ighZf
         T7nmHNF/WplruvcnyDoUIj/YAQxBiQ/mlW2J0zy1inPVZyEVpxBzPfxZOvTXhcpIFyvW
         eO8cpyQflaypo/gOKfIh13JO/nDtTXRFsq/3HGtfJR3c7+2Rl/SnNQYenP7TFnd+YvOr
         JoVW7j97im1W/Wmkg9Ri9j7tmVxDri+CKLNL7ARuIOq9fwSiAqL73puH2LPoynU5HHCu
         ysL2H/TKiMa7yDYifsyMNAzDZnDEPDHFHJnJveGzb00s+YdSCNaKbzw25HxksfNfMQIv
         e7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025469; x=1798630269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lks+i0ksU3eLC+rI/8RsaskPWGd/LGVlSaDXYBq4C9I=;
        b=VOjl6mkXKg38wiEG+TKCd51yNTztN2n0hDfcfQFNGG5pPyLW0yVEXKmgt4YfFVT3Dc
         ZYizXM4I1du5Kfli31zpwjJeYXnHekJqEmkIpm0ZgLUetLsjHxGrILKjuUDCjKxfPlPw
         GIiWZw9oZR5ktqdGa0VafQN3YaU6k+9tpmLws6p/IMm+SxK02iAKrf1g6aHoII6eCfwp
         /kMS19E/bpv629FzNKYkK5d6Cy0qMG2wRCq3iG4Ib2n8kRHJ+5wNxbFDgg4zqKBViWw/
         aOvpeuI5hCnZbSQRui578Qe4uoMpAY9iUVNpAwpDJ4SQhwrA4jUN9nYz1MYKEluUUCFv
         q+dg==
X-Forwarded-Encrypted: i=1; AL+hErG/xxVQoeXJu4surRxP23zMFQoNjqACdXWOiPzrZZo0dBrxhHKZC+FoVOpqza85OfA92p9yOPWHbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUnDZqf+pl/pJRtQC6ETwglwy3fgtQAo/zzXCoRpiBObcTKwun
	1AN3Awb9LCFTavSBN8g14sZn0qokPQmBFIcOk2coiL3GkuFPNvDK8vxR
X-Gm-Gg: AZFdTZf9+Tb+72XlZka52B3f55bKz5+s/JAxtw++czWAt0ObMUGxRhthcxlmU1U9EBz
	axWiRAJw/+iyIBWGD3o7AsOMniX0xJzGtSm8U5MeOtsbt4SHQGvbalj2EFyItkkxahx2ismdn76
	QqRJdvK58B/Y5MjaS0CpYHBpTOPibuaOqjkSmLag9QsTrkxMioFfzCTO16CumZx/v8alMVEMYnF
	K7Yv3IlAiGhL/TF3YL7jueZ6OV+591R8nxXx7+J975WldO9QOSjcpqxXqHejQmPFDv9NdnQQzrL
	Fz3x+7HICZJOYHANPqsObRjMjP+wpeQDQttv3qviZxrlqMAPp/+cAwM3/BryoIlimRqxgO+ixOE
	qMHljC8fe1tNpPSI86kXHsYg6ApnwW7h8r3GxdGjDkYOrET36IokDKZTp3+uHFwzyV/2pOTvGIY
	OZKZl/i1ks0ud7VGFmyvgXVIX8/aMAkMLbNLiC2IPawNMhjdCLVHiezSEEKUAj0wk+HnpJWal5c
	44iajl9IrtPiBjoQGBYMYULqZHyEex0q9d6ORPq85SYbHHuZyKZrmwDuh8ldODIVmaoYacml6bN
	96V8k4aTQRzxUTcKU3qiBZjmCSOmoDNc5jbDUhkoqUfslQPu0jxRZpbrH2qZ6iqFvoFIdZNnYw1
	Dtfny8xGCl0TfavzUJ28Yy+Ank2Sig8Dj9OpgjPo=
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr97236465e9.27.1798025468716;
        Wed, 23 Dec 2026 03:31:08 -0800 (PST)
Received: from al.lan ([2a00:23c8:73de:301:ff5a:531a:9575:1c0d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm121577845e9.3.2026.12.23.03.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:31:08 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: rafael@kernel.org
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	linux-pm@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH] thermal: intel: int340x: Fix memory leak when parsing PSVT
Date: Wed, 23 Dec 2026 11:30:55 +0000
Message-ID: <20261223113055.144765-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Aaron Lloyd <aaron@iterationlab.io>

acpi_parse_psvt() returns directly on success, so it never frees the
buffer that ACPICA allocated for the PSVT package. As a result, every
successful ACPI_THERMAL_GET_PSVT_COUNT, ACPI_THERMAL_GET_PSVT_LEN and
ACPI_THERMAL_GET_PSVT ioctl leaks a copy of the table. Only root can
open the device node by default.

Fall through to the cleanup path instead, as acpi_parse_trt() and
acpi_parse_art() do. The parsed entries do not point into the buffer, so
freeing the buffer there is safe.

Fixes: ea197ea2ba57 ("thermal: intel: int340x_thermal: New IOCTLs for Passive v2 table")
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Notes:
    Tested in QEMU with a mock PSVT on a debug kernel. Before this change,
    60000 ACPI_THERMAL_GET_PSVT_COUNT calls grow unreclaimable slab by about
    120 MB. With this change the growth is about 1 MB, the three ioctls
    return the same data as before and KASAN reports nothing.
    
    Not tested on hardware with a PSVT.

 drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c b/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c
index 0a548fdc4a7e..d9dbbb45c971 100644
--- a/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c
+++ b/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c
@@ -339,8 +339,6 @@ static int acpi_parse_psvt(acpi_handle handle, int *psvt_count, struct psvt **ps
 
 	*psvtp = psvts;
 
-	return 0;
-
 end:
 	kfree(buffer.pointer);
 	return result;

base-commit: d07087a96e3c6b823f7257ab162401fba4537682
-- 
2.53.0

