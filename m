Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772811;
	b=Ic75LNv7OrF6zHUm+FQ6BR9l3C2R10D/W6r4Y6Pu/V2UvpFv1Mo2Gu4whHIP3QnYDk2q
	 UuL/3GMfdUdJRkiPIRMLU48ggVlZN1pPnvcKWgD+oPRu4RnctfuSBNMfQ+xzp0WHDno7f
	 a4pa2dtf8CTA0BWc1rJjtH56Gj9Cv9o/RO7fAkra0lCYgR4LyUqY+TRmsVg6iaEg5GdEV
	 0BWWxcloU8Q96RSewJEliI6qJdAkeK0BSldxYy7ndLfaZ8TSb06XUt0nF8IDba5fhA4zy
	 Llp7CSaDdIIrqH34SJE1IiWgio7V+LCKmwadJ2jPBWOmhnQOfK/KW9nzv15RXBuu8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wMs34Xb7SlKb/nv+6Rwh9t4Z1ALwqoUGgqhQeLUgiTc=;
	b=tvfSbH+qBeCcppzapapVWvCum9gAd7G8Ufc7SoB+klXnbMlgClJ+2dvywUA8rcUpF/99
	 B+JzoVgRkN7hsdWadvDnuWuwBsz7UFUJtCvI8DpZ+RFTbMdpbg/NJKPuGcVjyU0OXF/7V
	 djXfwM1Lf/z+sbUyEvXOIY01tpVOU/82aCxXejfuub94I4/EFJZLeYNb7dYirQ+nqfYNW
	 JfKKl7iS1IcuVwoNe0OHG06df5Ya4hpIzkBZe9AGa87Sq1kvXuZvuq6PXL65K4vTJSBGP
	 KcqtyzhPGlnCJhF0HW3RB8Dt/LPCHjMS6fl6CBxfsDb1QofVMxcH0XrEES2BUj632uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=J0cF8Bck;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37DC606A32D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=J0cF8Bck
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso759876c88.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 15:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796772810; x=1797377610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMs34Xb7SlKb/nv+6Rwh9t4Z1ALwqoUGgqhQeLUgiTc=;
        b=J0cF8BckwffdGazyUM6cXxH5lEcFfEmFNCK1MtN2Zgbr40MEH1t2aE/TMHscinbPCA
         KpjE8D2gKsqvhIU/QouJuMOM80tesbsGhe8fh1mqn1kNPzohzSk+lCfzUPxj50ED+f92
         1LffKEDnZJfyxuPe0GeIRVingSiNXbuZUg1EGV9iY5PajFYT8nHmZxV08IyfcT0hHPTE
         bS0yPq5DOuIEgdDoar8pyJTFepVCxcg6mHyNqT8C9hVihjtOmHcG/XYymCEXEw0xjya/
         AS/PQ1dyCtb9b4Tru0o2gSFNFeue9g8BNiagidfmBWhThis+8MeGLp/nRw+SBsa4Z44m
         Trwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772810; x=1797377610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMs34Xb7SlKb/nv+6Rwh9t4Z1ALwqoUGgqhQeLUgiTc=;
        b=nIqWZASa3HzKJmryI0+yd3H757kxQwgA1FK7LfXAyGsLZLXplWGG00VrUh5rwF8A3t
         M936UvPlb54Jd95k1mW7qpVOSRA81ntLFftd0QypGyNrvRAb9LwFt5UHZLxWRntoIavi
         e9RpNCDstWK32SG4bZCQ9sST4w1e7JFl0+eGgij6xuOAH5xximcp277J5RqkhoM3Vys6
         22vF78vgm6C92g+Pwieu5TTnUkP0h6c53OeKJfjJ2W5yiPD27LPads4V5aQuV2RRypZq
         5JkVF/ZwmvMJgH7B6OnA7MORjizW34EDVZSbAjUMQ7cSZvDM8RGtyV7zsqvhjMVisHH0
         cLtA==
X-Gm-Message-State: AB4q+uF9p/0EU3MTleT4okCjocEOgbgHDf86j0FzOyKI1bCH0QMGhBKF
	iVI3KRwyM++Fo1A97fkT/syvs3noqST4IWfCWieEMjUKSNxn669orqx9nIgwICYBRHQ=
X-Gm-Gg: AZFdTZfeZjGB3r+gGm1U9PedqhjtN1G7xQKfhXje+f/gpxuJ4RXOtZlCzwy6yiX2Yw3
	bCJl8QMAiJ3GQ9pn5WzjOiyDLglaa45DCQvkTv/dRvw26DVTb5DbglYSmyDwQYQydP8YYYMILLS
	1PfXb4/ndhtkJHrJraN5P8HeNrCLQoLaE0tGwt/d+TlFFp1Pcat8koz3l/LZWzYRhgz7GojeSbg
	gFKsxRFcFEnSz3viEALsG/wbgxLvft6Kd4rxZlIgroM7igWTpC7PRRB2XQnhdI4o1OPr/BHKSKN
	HxMGQ/KdUELofSRM9q013UNaPW2zhkMQegsN9E0lf+tNrzplB7wWuDQDV9XEj46cpAzEjs4fO1C
	bQcV2KRtb3+/QYTltLpw9hy9WXavjSPAnxc9uoSpet2Khz5Alq6tcPYKbo7e2qj4xN3kenv2zTz
	TrDJNbPd2YgDkhyl/O7GzlnfrITTvmi6uP0Bg4ly+hW7V4SyA/JX5FANSlVuhr90JO7ENlaEt8A
	Pth2r0Q5Ivq42dHIuJAE2jeWnzHLZIq7IuDtQU17qRowD6ShunBMbvBUsYzUw46nPFVtj8fBSpP
	L8iEIzJdoXfs3P35Li2SARXb5kkyy5vd2M3YPVPsBl0NabmqkF7Ywqi1xKGuOaHANUC8/H8UcdD
	ha3Mv2kMDXc76pg==
X-Received: by 2002:a05:7301:da86:b0:386:b089:3520 with SMTP id 5a478bee46e88-389bc52126cmr826713eec.19.1796772809614;
        Tue, 08 Dec 2026 15:33:29 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm1373286eec.6.2026.12.08.15.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:33:29 -0800 (PST)
From: Priya Bala Govindasamy <pgovind2@uci.edu>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	nm@ti.com,
	sboyd@kernel.org,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	ardalan@uci.edu,
	zhiyunq@cs.ucr.edu,
	dzueck@uci.edu,
	pgovind2@uci.edu
Subject: [PATCH v3 0/2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Tue,  8 Dec 2026 23:33:26 +0000
Message-Id: <20261208233328.213037-1-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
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

Dear Linux kernel maintainers,

We are developing a tool called FerroLens to detect potential unsound
behavior in Rust code in the Linux kernel. The tool internally uses an
LLM to detect bugs. We then perform manual analysis to verify these
reports. FerroLens reported the following bug in rust/kernel/cpufreq.rs:

`Driver::PData` can be moved between threads and shared across them, but
it is not required to be `Send` or `Sync`. This is a soundness issue and
no known failure is currently triggered by any in-tree users.

Patch 2 adds `Send` and `Sync` bounds to `Driver::PData`.
Patch 1 first removes an unused `CpumaskVar` field from the `PData` used
in rcpufreq_dt, so the driver still builds once the bounds are added.

---
Changes since v2:
 - Split the rcpufreq_dt change into its own patch (patch 1).
 - remove unnecessary copy of policy CPUs into `mask` in `init()` of 
 rcpufreq_dt (patch 1).

Changes since v1:
 - Add `Send` and `Sync` bounds for `Driver::PData` instead of just `Send`.
 - Implement `Sync` for `FreqTable`.

Link to v2: https://lore.kernel.org/all/20261204010823.10596-1-pgovind2@uci.edu/
Link to v1: https://lore.kernel.org/all/10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu/

Priya Bala Govindasamy (2):
  rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
  rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`

 drivers/cpufreq/rcpufreq_dt.rs |  4 ----
 rust/kernel/cpufreq.rs         | 10 +++++++---
 rust/kernel/opp.rs             |  9 +++++++++
 3 files changed, 16 insertions(+), 7 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.34.1

