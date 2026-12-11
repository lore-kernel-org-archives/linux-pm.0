Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005779;
	b=VZeQ0F/37AsgZ/a8TM+1rcqnFvG57bQZAAxRoCFlnWSHk5Q1xbi8263V9azdGuJbT9a0
	 slPjzqzc8/XS/tG/uDKNZqpB+CZJC756DwpCuM/+gB5CcFuOT9Vzh1IcM+kz2Gas54wVB
	 lrXEwN/LxByGFd+SA78vmXMCnQJ6CQolKo981gkgmTt1fRuXimjMZgz/sD237LNcIBss1
	 +oBnkNGPxbeKf1qtQ7qk4V6Nm36K3YZeZZors1h6sJ7nLOKBoedPQk/6r3acrrQHQrJBm
	 8Rmbssu2bD6jkxgQNJ73ta2HzxYZfCBbWqJQESvhs4SFADJGk6xyPltvRu/VjyHczEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Fucp5eke2hLVnaBRce/VYNXJ59Sv1ycRzYM5RLjvUg=;
	b=dfPL7+G2dZtKS6hcFK9GwHA+7r/5T/UGwG6ivmxBYuQ+216GJQwwUMSllz/pJcUWo78T
	 DewdV3xrX1KCFxQD6i2Jb9JvdTPlu6cSQp2mp8ZVJUJSBvu3Oex095bPLV/rJW5Fdtu1w
	 ocmibxigFRHqFywyGmVxjrc5Fx2gQJtNdwmyZdAnTjsAdP5xw4XYM21P12XgGxSIEdF8R
	 aK+O6q9halT3ZrmBlpwMPuHOWgYXwc5QYKEMP7WhLrDqrqOtweXen1CmLVcaruLF8NyuV
	 Ndyu7yN2zpV/KQWfRyU9gvgyFOv21g9/XqRoOBm6w1THo/VRR4TCUskyz2ZTmcUwZhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMuYFzwQ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC710606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC710606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMuYFzwQ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so490840f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005777; x=1797610577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Fucp5eke2hLVnaBRce/VYNXJ59Sv1ycRzYM5RLjvUg=;
        b=lMuYFzwQg+42e87RKAtrghWQ98POBOJs7dlNl0vkeRGsoooeziBqm0N4Opvr0g0dtd
         vIyHWKRdL+aBDXU40eyDVYKMURbDt9T2B3bg3GfgpUvF5CzcqzoNptx3VXHW87RB5LeI
         6HZQwR1cMjz+NuRq4//AT3zIHmDyHDpLoP5svT2KIO4DRExzDgBJ9IqmfmyHP3hLPqNi
         Tty7iU76nv+mhBavmROJVtF6gJdUOJukZfbG4rckjaG/vU9oOYrXr1hRVun2RcPRwUXy
         GsUmsFOmc/LgZccTVysvIZd8Yh+ssgvZPe0KI3KJhv7BYfX79DnSn+vl/nMEJ3XuUm6t
         G0FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005777; x=1797610577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Fucp5eke2hLVnaBRce/VYNXJ59Sv1ycRzYM5RLjvUg=;
        b=JRPTYqezyDjSsBu/JBoep+uFx1EgePQmHgQ969HdiUtWoGmr7RBn3hfneI1OSNAqDb
         8uRFy8qI4HlO9DLoT8cYvHo/jYE7tVvU8xIx0pFvtZAOrzuUwNOM2MgDlW8L70Dq6vIb
         4W17/CL9Q4sy7QjH0l1UC8e/fQi51WAJJrHdspvh311sV1MQYBetzk2xLqg/KOcyaXyt
         5rS3NMOcYuuqBjdJgh+BeucRBbMhEc9TTg6VqMvpI3g6wQDla8h4/dcSlJOK0o4FChkm
         YQr7UTzSq10ZayvCaZZ1hZYwzQrcb7mt9dGwGgtvM3tSbc6azA+FBHh/HFH+k+78BAnV
         YodQ==
X-Forwarded-Encrypted: i=1; AL+hErGDSzD1g9+so08Vk4wv6IqTbV2Onta6GUZbtelqabFcbAebxf7qqkYP6YzDUXb8dQlMmm0e/imfPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9afgUS82ES24KS6dEiCBeLn6ZCvaLWyjKaEEiMCPCfJJYXrSde
	97ujAu6j+lRQAiVjOuAve6pzNTqswDae/FezQeWz3PWdRxc2rfnv2ZwP
X-Gm-Gg: AZFdTZeWxvIfErJvPOmpKyOnN81j+jDHYm+1c7FOtxmqHI/3GRWza4DJVRvCxqpd4Rm
	2HsGvDaXfFCgiCkcJTOACnxu/+XUbNj2Ql8V4vosgHePn1g3JofWGEA9AFSVrzT2d/HWNuVbvMX
	O8aww3IWKJscWbaFhYWdtASbN8twhxOrwbkBm9g+6BhY80ukvvH5gyDphbkHrytYzlRWeiZqEOW
	VQNWJnRSw5FIay1l+Yf5+2qAYnEor/JaiYQ3zGaaz3c7yciMQy1zo1Do/WCoozKcnIzCDQOVrXp
	2YKMvU0vSWym86yvul9qodBC6fCvgjV4kE8TCc9YhOtv8LdtP8LWb8o/dwC6QgB7jtfiT7XZN27
	yvUrLkABXHwLIN+NOdkb/QkBMaEm7M4mgmwGJ7PYStFa1rBt+0ITMobTdrC3EXNkmklZD/xxCss
	ZohhL5pe5/qtT+cOfotikNKgjEgz0UnQ6NDOqKSxheHM8fSkYOWhwB/2OA8aTlt/g5TgsclBfN2
	UV/7gMj1uGpgmTSjqLXVBlFGhVCv7UqpGXOq4G/Rv7Um+ayKMVDKj9KraNcbCI504N8w/quLujq
	M4l898bS+2AgFuxNic/Gu0rzS46sQI/rCZAx8lHC1wolIsGRKoGUULLSXFbxQYvm1EuRCLywsg=
	=
X-Received: by 2002:a05:600c:1382:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc2c9608aemr41499995e9.17.1797005777178;
        Fri, 11 Dec 2026 08:16:17 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm46153285e9.0.2026.12.11.08.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:16 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Fri, 11 Dec 2026 18:16:01 +0200
Message-ID: <20261211161608.1773-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The GLINK interrupt is not suspended, so PMIC GLINK clients receive
notifications while devices are suspended and can access suspended
hardware (hit on X Elite [1], SM8850 [2] and SM8750 [3]). Commit
c7c56b6ec077 ("soc: qcom: pmic_glink: Fix device access from worker
during suspend") fixed altmode as a stop-gap and left queueing and
wakeup filtering in pmic_glink for later.

- Patch 1 clears connector state in ucsi_unregister() and serializes
  ucsi_connector_change() with ntfy/connector updates.
- Patch 2 disables notifications after unregistering connectors.
- Patch 3 makes ucsi_glink handle a remote restart before register_work
  runs.
- Patch 4 delivers notifications and service state changes from
  system_freezable_wq.
- Patch 5 reports wakeup events on behalf of wakeup-enabled clients.
- Patch 6 enables wakeup for ucsi_glink [4].
- Patch 7 makes qcom_battmgr wakeup-capable for charger changes
  (disabled by default).

Based on next-20261127. Patches 6-7 depend on 5 and patch 3 depends on
1, so this is best merged through the Qualcomm SoC tree with USB Type-C
acks. Not covered: client work queued right before suspend can still
overlap device suspend. PMIC GIO [5] and RTC [6] notifications are also
held back.

Overlap: Zhendong Liu sent a patch resetting connector state in
ucsi_unregister() without a lock [7]; for ucsi_glink a concurrent
notification raced with ucsi_unregister() in 5/5 runs with an injected
delay without ntfy_lock and 0/5 with it. Jameson Thies's v2 [8] enables
notifications before registering connectors; patch 1 guards both ntfy
and ucsi->connector under ntfy_lock. Both authors are Cc'd.

Tested on OnePlus Pad 3 (SM8750, 7.3-rc5 based tree): s2idle unplug 6x /
plug 4x with no reset (vs 5/5 resets without). Simulated back-to-back
DOWN+UP restarts on the updated patches 1-3: 5/5 + 2/2 mid-unregister
DOWN+UP (single re-register each, ret=0, 0 errors), plus earlier 5/5 vs
0/5 race and unregister-timeout checks for patches 1-2. Real ADSP stop
resets the SoC on this setup with or without the series.

Changes since v2:
- New patches 1-2: reset ucsi_unregister() state under ntfy_lock and
  disable notifications after unregistering connectors (Sashiko; prior
  clear proposal in [9]).
- Patch 3 (was 1): re-read pd_running and clear pd_restarted after
  ucsi_unregister(), check ucsi_register() return, fix Fixes tag
  (Sashiko); dropped Konrad's Reviewed-by from v2 due to these changes.
- Patch 7 (was 5): also cover QCOM_BATTMGR_TAOYAO (Sashiko).
- Patches 4-7: add Tested-by from Joonhoe Kim [10] (patches 4-6
  unchanged; patch 7 unchanged for SM8550).
- Link to v2: https://lore.kernel.org/all/20261129134442.579-1-tvlad744@gmail.com/
- Link to RFC v1: https://lore.kernel.org/all/20261022164151.592-1-tvlad744@gmail.com/

AI assistants (Claude and Gemini) helped with the analysis, patches and
descriptions.

[1] https://lore.kernel.org/all/20250205-ucsi-schedule-conn-worker-on-freezable-wq-v1-1-107d1356b77b@linaro.org/
[2] https://lore.kernel.org/all/20261020132432.998-1-26rote@gmail.com/
[3] https://lore.kernel.org/all/20261111090122.134-1-tvlad744@gmail.com/
[4] https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/
[5] https://lore.kernel.org/all/20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com/
[6] https://lore.kernel.org/all/20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com/
[7] https://lore.kernel.org/all/20261205-upstream3-ucsi-unregister-reset-v1-1-201f7b2f4107@gmail.com/
[8] https://lore.kernel.org/all/20261204012637.2469388-1-jthies@google.com/
[9] https://lore.kernel.org/all/20260903030356.58597-1-ivanrwcm25@gmail.com/
[10] https://lore.kernel.org/all/20261129232907.451-1-26rote@gmail.com/

Vladyslav Tymoshchuk (7):
  usb: typec: ucsi: Clear the connector state on unregister
  usb: typec: ucsi: Disable notifications after unregistering the
    connectors
  usb: typec: ucsi: glink: Handle a restart of the remote before the
    work runs
  soc: qcom: pmic_glink: Deliver notifications from a freezable
    workqueue
  soc: qcom: pmic_glink: Report wakeup events on behalf of clients
  usb: typec: ucsi: glink: Wake up the system on connector changes
  power: supply: qcom_battmgr: Allow charger changes to wake up the
    system

 drivers/power/supply/qcom_battmgr.c |  22 +++
 drivers/soc/qcom/pmic_glink.c       | 272 +++++++++++++++++++++++++---
 drivers/usb/typec/ucsi/ucsi.c       |  39 ++--
 drivers/usb/typec/ucsi/ucsi.h       |   3 +
 drivers/usb/typec/ucsi/ucsi_glink.c |  33 +++-
 include/linux/soc/qcom/pmic_glink.h |   2 +
 6 files changed, 332 insertions(+), 39 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.43.0

