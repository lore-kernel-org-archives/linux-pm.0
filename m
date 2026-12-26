Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277705;
	b=Ls2bTsoCGMe2aSSF6dzLMrq4LIshMfRPIvmhpYE1rZ/Nb7deL+QFdZfIKH8a7QdydfW6
	 rMeobrPagvg3kLdylChT75xsrx2f8O60GOljgx4f6fgGKZlqdUV3Yz+A+vS5/G09r4ORG
	 vSFu2fbFT0727JEBiue9AQCivJDhkcu+eCWj/g8J+hqSJMlYHFG18IFI6yr70kEJZW2CQ
	 lhH0Mq+fyWPLBCbJ1aTklWTVYSyTWtauGZVE6y741g1NFSu5Bd/gRN0rHKLHk3Iv/vbWB
	 2Y+mXBVfQUX4rHvf7jE+6FlkkErYCYe8eIct+0FU5GM44wZZZ/aYLFLzhX0Rlc2J/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
	b=Mzj8hFb9u36drkw3LuePvFOpDiB5QhYuJ7AU2pxiANCYi1v242aH+JZ2oY+Gua93HbO0
	 h2/8uSp7worP2UY5KTHY59eqk1nGrXfj11rfOiR0MDrkwWYKWPdimCMINHLy2NloneeLj
	 LCBQtnuv+Tal4F1VvQJ0lTOF7+1/DEGhQGHWzlb/WoORN/I11e7HZl6319+dWOwMop9wG
	 UjI1+T9IPauAhnhmhAae2J2nAPpKpz2flAnM9Az50kkQHoWfseXoy1MxOFN2AvwgZZHbV
	 p5EG0a4ue7Mj3iwUTyKw0zZHM//m4ac7Uzprx0+A5K2ECnJAKGwKgNWC5yxP6gYS3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087AB606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 09:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56c8410f28so754442166b.0
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 01:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277703; x=1798882503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=ExfDW5ycSCkpnRikmFE4AU/1uw2XrRotcrQKhSkcQhFVAUcPNDVGD4OT2SuKF7+OSK
         VSZAIy2+37UKsICl9lXQmEtGJf+eQ5jEGjLke6IfJ8kTlqzqtMLAZG7wxm7bTo8vDjvz
         sJajJmGzLDttlOLFwPKH/w1yTpcZdNtkIT+Rze71wxV0jw/cGyWk9VrnNiFZB0orckvx
         jL1b8wzZ5p6Tno0owGjuOIom22nGPzc42iml/0DzENkyKbb3s1pIR8jQkoWKoLTIAYO/
         oK/ksKwYP38gFqkIxzk60p3K+wDCD6Gh8RbELAYDfpHIftqU9s3Bf2G1OeaskVgIUjLX
         fPqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277703; x=1798882503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=JslZde/8B+Zhww48UdPj24Yij2F6NSGIOF4qhjIv2belEZTHF9LddsvYE/YrrEnG1E
         QFOejQctAcB71gsr1vo/+fviYJWJm3nEC79kUK77bGjx/ZU+pyu7tvYwQcLPRAQMdO+K
         I/X3xcfybfbAlg7DfPoggxMNGPt8UwYFmlseulorSaBrg6yWwFW6gkOexwvow5Ltm73X
         3lYidOzwSsLeMagcnCW6c3120/AR9yWngpe0G36Ug5B22O47/1UZUwK+rcWEuDZYF0vL
         SYCVGJJvmEeRnv5ow1TaJhzL2bQ8V+pWTa3f8ugom+Fx6kJTaUkymZQ3tf6Vx0Aildr8
         /cfQ==
X-Forwarded-Encrypted: i=1; AL+hErG+cpQosm1eM4/mr1XfeCWganYhwf3f100u7zhE1RKcGeWe+ycDnCCI0zNVDubpbB4WxC9uASWa8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEr1RpeVl9FX1D7iZALGS1fvrJsBAdc2SjmeQwa6sL5nr07cHFH
	sdu+GQ+I/VcUgshGIdJxCBL1JXif1MADYirPgcvw5fGDTUFOdgy9nb6xw4EYnx0qBCg=
X-Gm-Gg: AZFdTZencK8OviwYIgWTjBTnoxA4jzdanhuEiDpFT4+opmVhZBlA8MhWOANGGXjBcDS
	TnnZH4GU8h3NDJBvze9C8j3O9D4sntwDc6UCMXHLF3JxIXtzwOcKqURq2bRA6Itg2QOtu+cGSz/
	fcP+x1WmoNBoBRWa/wB0FeQtMnCTbRzmbVCdZ1ANL7nUDNRfXa+ZjxBYSmfIl3FabYu8l7CasSf
	LA0iuTztTfAqqSUPWpxyRn186vFVK+YoispNzOwoI9ElqtQAKmCnsanGZ2NVXnKwdTQ+73Err0b
	JS6OU5bIIDrkdywIZqXwG4h311Q5nw9MYzRZqe7WsmtbEoStnoYiptMQpOtDTRMs1P4bHluQzmg
	BOAZGPp1sk1mTy261KjteFzi7KXw17PsnFZS7Oxl7snZVw9a9W9JbCFVjmPM3woQ8wrQecpCFIH
	wJ/z0xY6DfgNMSnE3v/B6w7p5C+icB1ttx1xTCqPrpSPVv6ukn7P7TIlkTM4A8yvFqlGrWp7TdW
	ssuzzHzN0faaLX4RJU8kaXp8WuNB/wQPJRkJH22Ef2+jcJOvnd8TeO0NjLNsoB0XS/N7BDN0gYF
	rLoxlJcfgTRRIiEflu6PflqvdLnYg8Ig6O7W7B08NEekxg==
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr888886666b.12.1798277703262;
        Sat, 26 Dec 2026 01:35:03 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:02 -0800 (PST)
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
Subject: [PATCH v3 0/2] arm64: dts: qcom: sm6125: Add TSENS die temperature sensing
Date: Sat, 26 Dec 2026 12:34:57 +0300
Message-ID: <20261226093459.3957913-1-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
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

SM6125 has a TSENS v2 controller, but its device tree describes no
on-die temperature sensors. Add the SoC compatible and expose 15
thermal zones using the existing qcom,tsens-v2 driver support.

This is a standalone series. I previously sent both v2 patches inline
in a reply to the v1 cover letter. Please use this series instead.

The CPU4-CPU7 cooling maps need a registered CPU cooling device to
throttle the CPUs. Temperature reporting does not depend on Majid
Hajiheidari's separate cpufreq-hw and idle series [1].

Earlier tests on a Xiaomi Mi A3 added 15 die temperature readings.
At idle they ranged from 37.7 to 39.6 degrees C. The highest reading
during a 660-second GPU workload was 52.2 degrees C. These tests did
not exercise throttling or critical trips.

For v3, dt_binding_check passed for qcom-tsens.yaml. All four SM6125
DTBs (laurel-sprout, ginkgo, willow and Sony pdx201) built with W=1
and CHECK_DTBS=y with no new diagnostics. I also checked the sensor
IDs and cooling maps in all four DTBs both with this series alone
and with [1] applied first using a three-way merge. I have not booted
this revision.

An OpenAI coding assistant recovered the posted v2, compared the
sensor map with the downstream tree, prepared the standalone series
and messages from the review discussion, and ran the host checks.

Changes in v3:
- Rebase on mainline and send each patch as a separate mail.
- Sort the zones by name, move the vendor property after the common
  properties and separate the L2 cache nodes from the CPU properties.
  No changes to sensor IDs, trips or cooling maps.
- Cite the downstream sensor map and clarify the test coverage.

Changes in v2:
- Use 4 KiB register ranges and move the mapping explanation to the
  commit message, as requested by Konrad Dybcio.
- Add cooling cells to all CPUs and passive maps for CPUs 4-7.
- Keep Krzysztof Kozlowski's Acked-by for the unchanged binding.
  Drop Abel Vesa's Reviewed-by for the reworked DTS patch.

v2: https://lore.kernel.org/r/a3f071d3-6082-47a1-bb00-9d8e72fa3cdd@mswin.me/
v1: https://lore.kernel.org/r/20260821030325.1823829-1-admin@mswin.me/
[1] https://lore.kernel.org/r/20261125215550.1834075-1-majidhhdri@gmail.com/

Roman Linev (2):
  dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
  arm64: dts: qcom: sm6125: Add TSENS and thermal zones

 .../bindings/thermal/qcom-tsens.yaml          |   1 +
 arch/arm64/boot/dts/qcom/sm6125.dtsi         | 338 ++++++++++++++++++
 2 files changed, 339 insertions(+)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
