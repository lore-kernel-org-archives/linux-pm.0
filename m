Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018312;
	b=V8Ln0krFC/KDOW71EihtA61FYcISEiH7yV37Mg0aJ3wF+biZDZqAaOVng9t/oF5NDWR8
	 1r6nWhcTmsOv4Pipuu4LhSgDpuQTAVg1GjbeaJ31/pnxUdDhc57E6Ab6pTn5i+bCyfOLq
	 8/6HmvfvjLHcTN5g6JtJY6FA3WbuwRw9nG2UxjxdClS/x+MweZgdoULUS0OwaBPYVQZF+
	 TdoyX6vdxl/FQiNriuQBE6eUfW5ctgYdfdRLXV+bKAML3JbUEy9tKA9hwLJg/1200Pf5/
	 GLUqtApJaVAcPKQfFv36JNteJnBYIE1YxbGMSunfz6Kn5nqWAeMpD0w6jiQaVaTJ5SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
	b=u7siB5VVn0KlmqLWDlXjR9TE2qm3ChXKcskx32GBrnYq0vnKw0Vq/YBMjouWnaBaSAff
	 4ixluG7SNc/ZqJtb1nrBJp9ZloU18CntUtmX0dhLHVTJ0RbCL5gWU8CSficS6Q3Sd5m7Q
	 QKvQ8Lg0oc7CtiJI/Ctffbr5tkwyivBrUhuVHRT5xVLz9/UwD4utzjtGdfOHKS8pSHYBc
	 XjoUZQkxjXp3af0w8DJ/j5vrei6R8CflDC6oa0S9hBdfq91Zys/4lowy9g/2w+f8YPDol
	 Ra1YV05L8eKhCwN6tGaaIfKpNOPYaiq4xJk2JF0GKsPVBNEqRo0dCg2zTzHBHiofGPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DA6606A336
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DA6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSOWY2gQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso13929875e9.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 01:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018310; x=1798623110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=iSOWY2gQFB7jxs630Y5qydRSW8rljXAz+m8bVYJPZXXixzm6hYKBFIXonumFdeh36u
         eejs/VhMuPtKd0p9HmreWy4awvRQUgecHMmRttXkwKQA6BZyGW/ERgoZWoRDrunXqDqN
         VRGXxqSqDboddcohzZuc2mRFVqIpo8kwa1OTQGgm5kmgXH/xJgF/aCi/RHHj959E7wBG
         wive01R6Ddt46igR2D6gORyHSrcokXcRkmWSCpZAhdOEZHMB+VUPBCc+IhPISzrT9t+F
         0oee7bB/bkE2n8bP55N8uXz4YaBj5aY3ChIY10yptPDkEolkFOA+v2HywUPTmCARjSsU
         VWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018310; x=1798623110;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToRjn4SB8XFvjb5vlwcjzCnaszDCTCrnVaxD6Atlboo=;
        b=0Zl+9zT7+tS42z+AoX4hYl6yCgo2QXEvxreq9LhTBCNxOvcX8XgQja7LbxoIGHHwhg
         1jlPAQoP4T96dSt/EwwBiuNlbCC7He801StCRstKWeHGMdE1tYw35TruCWBhqdrRFzfO
         7G91G6fScadh8kL9jdhBw6/wuRPZLu9BN+13wbMg7Z9L1F3EXmeymRgu7zSJhyxDjyks
         V/jt2IfRmoh0f1Qaq8HOCC3uVogoZ3OWr3oPV7LFnqVban16//Yd0iKgiTAH+kkzXZHc
         qHdayaSKwaM4CwfHk6lP0dJt4A3Fao8uUiV5EpdfFEBC1HtkgjG90Q3qgO81O2F7mvLL
         rEfA==
X-Forwarded-Encrypted: i=1; AL+hErGTAnhpIxtWYAV29UyvDV0jeqTZqHzhyPg90C40y9WCs3GjzUM6He4frKmuo5u2lfYO0G96/ldvVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFO+Myl/xTtxWxq42IAo/uA8Cu+Z9GlWRaImYfiiltAb3GptLVH
	VtP6uA1f6P0Fdzjv4K3ckHLJDLckQDs5QyzO6DNpRtV2BjbVbBKzFiZj
X-Gm-Gg: AZFdTZf6c6c2PgtY6Mm92ub9U8NH6Un0HG0jLOw2WEKBDx8KexcPTIGdBQQ7rgCiIpT
	m2QXJGZ0qcTXXbDrCRUrDS+nDXMOeirYkxlGELVwinLIFM0kSTy2BethDrevpZFgm9Jm99nP3xl
	pENEdaBTMIFoXkOSkoVcZJTNzf9Ev3p2kEB3g03Clco6dxEnBdOaLDTOi3MeTgUkmloBJVT7o8H
	sgPJ4xsTSP4tUXKCp0+NYh9fKUmDsVzhSHQPhTXB4uXBySVCQ4TLfu6d20v1MltqQG3XyPMYT9c
	aiSsFHidghgCxODFz16LFZhcX/z2xG+hq8raNkmve6m8b4APQdUmUGxBckvKNuTsBfun2lZyiB7
	ArFly1nruVFbEoi3JXtEGiPi/wi5WkkQYkqcc9lAebMdPaBBCCjLVD+1WRGp33nFzVU3HXDJuf2
	lw0byc0M27Tab3zPQ1KoDvBX4F9nV6qc6eh4zfwROX2rGSn4xyBjeHgsGTy8bCi+epzaAtTZ31h
	Dghi/K22b4IwsJrv/BZR4W4XMNE1baInvJeRJvuqtwmF+BM6m0OnXrTB3bM0Ibm9ilQ00c69w0o
	9aCoChnSbqLXW4TMGVi+JTTnFvLDSresHbAEER0y1ubCAFGOe+85n8xuReWfH8Kj/8N/4+G77lM
	J49CTpyqKzlEZTfV8eq4T6F/R76IFMRG1nehAeVlgW0zRHdrw7I93Byev2qT8FvNhu409Xx3c7B
	0hcOF8adVsFC/+wsAO0u20oIFY+FZtVJNXKZVjBSC0iglZbvzQECtvauXpV8ULmZNW6ug9bqH3b
	Q+DshxHtCiukk/MK8s=
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdcf8be5cemr88322505e9.10.1798018309940;
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:49 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.17491054554636592651@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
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
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] Add OPLUS OTG VBUS quirk support
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on linux-next next-20261221.

Changes in v5:
 - Address the sashiko-bot review of v4:
   - Handle NOTIF_OTG_ENABLE/DISABLE only on the OPLUS-compatible quirk;
     other firmware keeps the unknown-notification log.
   - Serialize the OPLUS setup: enable_worker holds battmgr->lock across
     the notification request, USB_OTG_AP_ENABLE and the initial VBUS
     replay, and otg_worker waits for a setup-done flag.
   - In otg_worker, recheck service_up and read otg_enable under
     battmgr->lock. Bail out of setup if requesting notifications or
     enabling the AP fails.
   - Track a pending-notification flag, clear cached OTG state when the
     service goes down, and replay VBUS only after an actual notification
     from the current service session.
   - Disable OTG VBUS and AP enable in release_client().

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - Patch 2/2 applies (0001+0002) and compiles against next-20261221
   (qcom_battmgr.o, clang 23.1.5); checkpatch reports 0 errors and
   0 warnings for both patches.
 - The quirk itself was previously validated on a OnePlus 11 (SM8550,
   salami) running mainline 7.3.0-rc5: with an OTG adapter and a USB mass
   storage device attached, the port switched to host mode and xHCI
   enumerated 058f:6387 (usb-storage, sdg); unplugging it returned the
   gadget side.
 - The locking, state tracking and teardown changes added in v5 have not
   been tested on hardware; only compile and checkpatch were run on them.

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |   1 +
 drivers/power/supply/qcom_battmgr.c           | 120 +++++++++++++++++-
 2 files changed, 117 insertions(+), 4 deletions(-)

-- 
2.56.1


