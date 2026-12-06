Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527481;
	b=PISx41eT7BeL19dYt1/0AqiN42nMF6mgbKTDZrIXRv+bUHbM3EYtmHy/YhiyqJO9xEep
	 Ec1+bK3FcZN9sQ2es+td+a7f1dsrLfA36rHEZR9gRJxADwkygNYeC8nDs9VVfgSK2LCIs
	 NiJLc+i+Ycd0uwe0cWvVh3W4aRnfST2Rv451zeO3SBKz14AiwRK4e2Lvth9QLpKo5m1bZ
	 xNHJ+YNodwoQK2IyWQ42P2lVykEAwCG33H0PdtH5lqY8+70n6JgX6lA/8AzjNM9rX5rtk
	 b+zlAH8m/vAjHSGcF+KbfBYgDAEoYL2VuUNK5WfQE4YZKm1W3gNTKYSoyktFBH4WySQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527481;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=AJFaM2M+eLBUOA/PT8ToRB55Q1z11hPoyltKnoPbSeg=;
	b=t0zzIZwY1I5+qIbea4MzwJe1tEm6Mn4DyT3k7/vE18tzPES62pKSPYnEvOCT75xzkbY9
	 uM3o6gRGRKOjU+qGCBqAEHp239p8Np83WMLbqn6q/pitELNcQ47D2kjLMzw/LmtiYjz9o
	 fIBYobZXo4P9oIY6OCemg1uw4DdZLokjv1/0vfItCrQ3WicuZ7nvx9vhSMJk5gzUKd0Xz
	 8QaWatN0z+MwkCR7C9R6CI9UzqPwGHND0Q49wkAB8sWfwlCP1F9y2c5ty/JswxL7Zl2vu
	 hYdJ7ONW4zZEpjzBgb/zLhzQuEeNWCpioH3IkoINcaIyDeGd46KIMAvWZRJIW1dcMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006C1606A31F;
	Sun,  6 Dec 2026 03:24:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B303C1F0092B;
	Sun,  6 Dec 2026 03:24:40 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 19A6D18205E; Sun, 06 Dec 2026 04:24:39 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Andrew F. Davis" <afd@ti.com>, 
 "Mark A. Greer" <mgreer@animalcreek.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Anish Kumar <yesanishhere@gmail.com>, Anton Vorontsov <cbou@mail.ru>, 
 Arun R Murthy <arun.murthy@stericsson.com>, 
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>, 
 Grazvydas Ignotas <notasas@gmail.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, Ian Molton <spyro@f2s.com>, 
 Johan Palsson <johan.palsson@stericsson.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Karl Komierowski <karl.komierowski@stericsson.com>, 
 Ladislav Michl <ladis@linux-mips.org>, Lars-Peter Clausen <lars@metafoo.de>, 
 Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Rhyland Klein <rklein@nvidia.com>, Sebastian Reichel <sre@kernel.org>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, Tony Lindgren <tony@atomide.com>, 
 Xu Rao <raoxu@uniontech.com>
In-Reply-To: <20261203161316.319090-1-lee@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/10] power: supply: Fix Critical and High
 issues reported by Sashiko
Message-Id: <179652747908.338070.18131460890241041725.b4-ty@b4>
Date: Sun, 06 Dec 2026 04:24:39 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Thu, 03 Dec 2026 16:12:21 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> Cc: "Andrew F. Davis" <afd@ti.com>
> Cc: "Mark A. Greer" <mgreer@animalcreek.com>
> Cc: "Pali Rohár" <pali@kernel.org>
> Cc: "Uwe Kleine-König (The Capable Hub)" <u.kleine-koenig@baylibre.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Anish Kumar <yesanishhere@gmail.com>
> Cc: Anton Vorontsov <cbou@mail.ru>
> Cc: Arun R Murthy <arun.murthy@stericsson.com>
> Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> Cc: Grazvydas Ignotas <notasas@gmail.com>
> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Cc: Ian Molton <spyro@f2s.com>
> Cc: Johan Palsson <johan.palsson@stericsson.com>
> Cc: Jonathan Cameron <jic23@kernel.org>
> Cc: Karl Komierowski <karl.komierowski@stericsson.com>
> Cc: Ladislav Michl <ladis@linux-mips.org>
> Cc: Lars-Peter Clausen <lars@metafoo.de>
> Cc: Linus Walleij <linusw@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-pm@vger.kernel.org
> Cc: Neil Armstrong <neil.armstrong@linaro.org>
> Cc: Rhyland Klein <rklein@nvidia.com>
> Cc: Sebastian Reichel <sre@kernel.org>
> Cc: Svyatoslav Ryhel <clamor95@gmail.com>
> Cc: Tony Lindgren <tony@atomide.com>
> Cc: Xu Rao <raoxu@uniontech.com>
> 
> [...]

Applied, thanks!

[01/10] power: supply: bq27xxx: Check for short i2c_transfer() in bq27xxx_battery_i2c_read()
        commit: bf889e236ec13a2d7dc6658adf5af3985ab9b9b6
[02/10] power: supply: generic-adc-battery: Initialise bat_work before registering supply
        commit: 6cd6acab0fb4ec9a4604dd6e777f8493a6fc1228
[03/10] power: supply: bq24190: Manage teardown order with devm to prevent UAF
        commit: 5de4ff68ecb2cf0d13be79124c7760c3f081030a
[04/10] power: supply: gpio-charger: Avoid printing uninitialised chargetype
        commit: f315f8b0c63194fc231da91681ef4d4c03c7d09f
[05/10] power: supply: ab8500_btemp: Remove unused global device list
        commit: 58a2b093a5e9ee023a9aaf569ab12788b66d66be
[07/10] power: supply: core: Reject empty ocv-capacity-table properties
        commit: e33ae4d33e925d8edd2f14f19e3ec441867a3749
[08/10] power: supply: cpcap-battery: Release battery info in cpcap_battery_update_battery_data()
        commit: bb82a5e3ec04fafc832dabfd5f0ee35c4f2df19b
[09/10] power: supply: qcom_battmgr: Hold battmgr->lock in qcom_battmgr_enable_worker()
        commit: 82d5c85ec288d23ea382644348e9d263b93cdc5a
[10/10] power: supply: sbs-battery: Always cancel delayed work on suspend
        commit: 6cc36e057f0a7f61007bc8373fd47a21c2053a1c

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

