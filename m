Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277708;
	b=mH7SUj8pYIGiEW5o/ZvS6Rg0nmu+HO+HYwOK3JVjH9aDgR5a6NkawvMa95qU9ASBSmYZ
	 5CotT/EPosYG6KYkVyTpCBcL9GTiGY5mPUictUCZHM/QL/cnj91wzr598ThntsxNKLYeO
	 MKSNbFHetYQ1vh4LcKhdnUw1gKTkgTuVXnhbK8JzDJ/lJatDXSv0x+A2u7zNFAtpv+LMh
	 VxqmzsiJ++JCfje+PY3CCmLXSohCp2dRBYnjtXus0iquMDfMtGRRQHYk0/Uj3DYWG836j
	 Sra8GFBG7/VWurTo1nkG23xAODCaTFD7BfaFXGWzZ4KLyYjJP434DAiSt0fHHAfm0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
	b=zjKi92eQJaSCIHyVTeQZz2fvAdY9HPTQW8b24G3tQUsaVFoQc/PcIPvr6j226qZIDCII
	 NgVSELBtk6scskIxxlje0im7deAlJDuOkFq3pw4RQ03bL6pNlY/owbrIOZd3bfJTo82Ew
	 bUQTPtDMWzqUOx62NbYEt+CSXot3K2NXiWCY8L8SGOuHhq1M/JzVR5pj1QTuen4ZsO14N
	 pFIr7I9sDLTkRbDVWTACTz47A8DOK1NouJYZCwC+Q3MHqmSoQDgfEajb1WIPsjwlNRqQK
	 KjcguZZXpVJ0jH5oX3+0H5CdZp3sZ5NNwp4WK8VsjIgu52SxnbCE4XibP08eqEzC0lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DFF606A32D
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 09:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so4286867a12.0
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 01:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277706; x=1798882506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=g004+WcSeaYfHrHNvWnuFB3lXIdQhHhFVzVOc1srlTzbBH2Zb4RFuPfjCfIleXXoOu
         VJZltjaX0W6GdqhymL14l5HMXkSG+VpsukmFtxP64s/oGFA8fMb+yRhk7JQEnlF6jCwo
         5mHsdej4kv38JheRu8+DKWtkUfSLGDI4Uf0U5XsRSD4nlQok7o+U+vr/c12JaveSxEDQ
         XeLqeP8su0TKdEQqFPCKdOH1Ka4D9SlzPQw1yNI093GAEzyV/c+Oynh4zBRp12mkgY9q
         EkRwElV+Ou90+QGed5BBv+3yj2rO/9hi7iFWxTI7HAMT2LdLYBonH4FMRRAnSn1/O/in
         xmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277706; x=1798882506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=STdf88W7Zbre4u5/NUQryY1hRzgLZkN6wy256E3HVBwfFqYOzH3xSGvThmxsyQ/MdM
         3TdASU/+rySlz16uBOYsqnclKi5yW+Aq6xbydiNT5nXzkorxojvkocMJhxyNf9SqxECV
         kS8KCcmFNVkitw28N6E5XUSzDwErCV2rHEKIq1Or5bew9tmoAtLSBpVMLD6CaGMTYqZT
         Pb/vRKvzsRvuVEt5C1R61iXOFDlduA6wgz33V+t+5NJHT4fRGQI89bujsmfUAXzhYeLp
         P6ztiMpyCnQj4yRF8TIQmajxjF8x4WSoJ4DLn6I584fILUjaDDYqBZapaPsikX9T4k0n
         d3+Q==
X-Forwarded-Encrypted: i=1; AL+hErHIJC6GOhHwJr4fMIPCVPPywDrVqf/jhCOQ/s5vG0eUzrtJbcAu1g/0Cg0zzNQrgzgIG24a3dr4Fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6uYOirMSTOhemmTG4uz5kb6fWgxV6e+/ExJi20kDqU1VkTMxb
	zTIUgaezmxxsw8UpKjK1oMtssWrtsUiG7Sb8u2obCXUUKBz2DMtxrLFi++2RpJiV/Es=
X-Gm-Gg: AZFdTZfo51VpAfSlSuNceSOx3ezzS8wY2iCdBVC6PwY2MrVB3DCDJEj7/7ik0C76Imm
	MSd2lC1wLBYsUM5yvMc68aQca5PgdKW7bHv2wgOlBzrI9z5KkrFZKSM4zarUp7Sb524A/eroDZh
	gXtCiNNcfpmAa97Q/QJZ8b2qOUfpMIWtpB+LkvDDMOQY3Q3u6Jb8Ft/IZ/UPzvmKE549nPyMHX/
	Ic4gy/AqxgRBeqJsL/7nFcfpHR8fsZg1Y87fxDnWn3aGRbbIskE90yurB+wcA5yYkglzioSPNbs
	iAX6tibK+/2ELdbFhOP7/eW5z1qh94QthP7ed37JPITnlTR0aqvWXw1FshC+HpUCPfn12D/wlNy
	CbuR8UtUEelekv5hPY6QbjhiTIoWbZEyN1zUMV0BSs7Lu5xs+a61rD3O9Mg/YBdCukp4wf+eAI6
	MbdnO/Z07zOrRuSE5y5NvpQsaXmAtI96bjAXwe3xuGUhB7Jynh836XrKiTYLHK/OfjigOVoe38o
	+4HmDgtw7g6ymfOvlINRFNTLfNNJB6wrf1vv2RE2YDbaJ+wrrAY20fEQcmeh6hksWKLaYi7Lfk2
	R0qsGZ0eqS5+v9nnBN9twAYp3VDLM+IOo3ZCuodfHjawUQ==
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr6511201a12.18.1798277706175;
        Sat, 26 Dec 2026 01:35:06 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:05 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
Date: Sat, 26 Dec 2026 12:34:58 +0300
Message-ID: <20261226093459.3957913-2-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226093459.3957913-1-admin@mswin.me>
References: <20261226093459.3957913-1-admin@mswin.me>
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

SM6125 has a TSENS v2 block with 16 sensors. Its register and interrupt
layout is identical to SM6115's, and it needs no calibration cells
because v2 self-calibrates, so it is generic apart from the SoC-specific
compatible.

Document it in the v2 list, bound by the qcom,tsens-v2 fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Rebased the same compatible addition. No change since v1.

An OpenAI coding assistant recovered the posted patch, rebased it
and ran the host checks.

 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..2436e51d7e20 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -81,6 +81,7 @@ properties:
               - qcom,sdm845-tsens
               - qcom,shikra-tsens
               - qcom,sm6115-tsens
+              - qcom,sm6125-tsens
               - qcom,sm6350-tsens
               - qcom,sm6375-tsens
               - qcom,sm8150-tsens
