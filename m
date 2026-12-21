Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824297;
	b=gGu4vk2VWxxOyQYUt57kWB9GzNE2cVXoYNy+J4+m8Flf9ldVWTxOMxowuT6PDq3nf7SO
	 DihrF4UrM4ntgC3gH8GjuI/cbNxxK3RYlq3m09cPVlaxw76MPIBQpzXdujZByPFfN8KLy
	 ubHXO+sf/f1ngzWQ+QKqq2JK6wTslMLP5orjbOGIy10Eh0l9zJl7qVOZS9jdZvMvWG+uV
	 4lddC1u60qZCyP2E8oodTpy+lbdmjYNB5B9R6HcqiKfddOxD1u8gcgQurIOqLUKiljVfZ
	 w/XlSiaErAJnu6c7pOv1tqoVKAt1s0T5TR5MPipKB18df7zKWfareTNSn+y7Jwc1m3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824297;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EXST8+vHUDBNgHbrq9tQWy8/Oz0UjsPREqm63Nimyak=;
	b=WYbAQScxI+DraFNT3GPCz2OveF+UPkglR4N88lWU+SekmNiAAFSK87rki/iqE0O6osxi
	 UDvsHIzGtqrEOC0OPArz2FI7FDsDd10M29XfKNBWFjpAorJsOAavpL3ciBZrOeJYHRsk4
	 Md2IpSai/CkYhdAe/iQ/NcydDfXWshZRZh0JmOfo07ifc8jydTHsPVJp7SrYq58CKnx+j
	 EpWzwV5IVnxFWT7XpJMihlVmrjJ0C9xvhGsyTy2VcXiXWuoRN5FwktAVb00gINCLCbC26
	 5IQyMB6MYUHBfhKK36SZFowyZGwlK4XcclPdcEjd1JjcdVJ2pRSKlq8+gEldgdJh6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F0BD606A31A;
	Mon, 21 Dec 2026 03:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAW_kcinyhrZ2YyAA--.5709S2;
	Mon, 21 Dec 2026 11:38:10 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXsVYenyhr8BUUAA--.36542S2;
	Mon, 21 Dec 2026 11:38:07 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: briannorris@chromium.org,
	linux-pm@vger.kernel.org,
	srini@kernel.org,
	linux-arm-msm@vger.kernel.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cy_huang@richtek.com,
	rafael@kernel.org,
	ulfh@kernel.org,
	dianders@chromium.org,
	M202572300@hust.edu.cn
Subject: [PATCH v3 0/6] ASoC: codecs: Use cached regmaps in runtime PM callbacks
Date: Mon, 21 Dec 2026 11:38:00 +0800
Message-Id: <20261221033806.102-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMAW_kcinyhrZ2YyAA--.5709S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJr4xWF1Duw47CF18GrWfKrg_yoW8AF4Upr
	4rWFZ5X3s5JrW8Zrs7Jw17W3WrGrZ5AFsxuw1kCa4rZw1ak3W8Gry5WF4jvFs0qr45W3Zr
	Z3WUX34xAFn5KwUanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH0b7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	W8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8Zw
	CY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC2
	0s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JV
	WxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0trc3UUUUU==
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

When a codec is unbound, devres detaches the regmap entry before it
runs the cleanup action registered by devm_pm_runtime_enable(). That
action can trigger runtime suspend. A call to dev_get_regmap() then
returns NULL even though the regmap is still valid.

The three WSA drivers already keep the regmap in their private data.
Patches 1-3 use it in both runtime PM callbacks. Patches 4-6 save the
regmap at probe time for the Richtek drivers and use it the same way.

---
Changes in v3:
- Keep the WSA884x fix from v2 and extend it to WSA883x, WSA881x,
  RT9123, RTQ9124 and RTQ9128 (Brian Norris).
- Split the fixes by driver for backporting.
- Link to v2: https://patch.msgid.link/20261219045602.2833991-1-m202672221@hust.edu.cn

Changes in v2:
- Fix WSA884x instead of reordering the runtime PM cleanup calls.
- Link to v1: https://patch.msgid.link/20261217144228.3203975-1-m202672221@hust.edu.cn

Brian Norris (1):
  ASoC: codecs: wsa884x: Avoid dev_get_regmap() in runtime PM callbacks

Quan Sun (5):
  ASoC: codecs: wsa883x: Avoid dev_get_regmap() in runtime PM callbacks
  ASoC: codecs: wsa881x: Avoid dev_get_regmap() in runtime PM callbacks
  ASoC: codecs: rt9123: Avoid dev_get_regmap() in runtime PM callbacks
  ASoC: codecs: rtq9124: Avoid dev_get_regmap() in runtime PM callbacks
  ASoC: codecs: rtq9128: Avoid dev_get_regmap() in runtime PM callbacks

 sound/soc/codecs/rt9123.c  | 6 ++++--
 sound/soc/codecs/rtq9124.c | 6 ++++--
 sound/soc/codecs/rtq9128.c | 6 ++++--
 sound/soc/codecs/wsa881x.c | 4 ++--
 sound/soc/codecs/wsa883x.c | 6 ++++--
 sound/soc/codecs/wsa884x.c | 6 ++++--
 6 files changed, 22 insertions(+), 12 deletions(-)


base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4

