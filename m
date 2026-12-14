Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243308;
	b=0si0wOXbmqNzyuj3j9TV2fSuKbMA6ycxYxsvWh9UFdN+u6/e8zYyJhaFGobtY7wzgZY8
	 8twdlqp5Jvi8jSDTQUXSdpYykg5aPEA2uAifZuenWAavcE0IIIhUTNZ4krjeVTwjDCsnB
	 lYY2i+KPdRHGVkMApuDfAr1w9FycqJNgeJ0zr37ja74QgjoRvwPbekBzjyEOHkEAPNZ+F
	 4D/6vXJMGjkXy5HKMXtAHxs0wqAzOfhf6vgaJbI8YmgkVqUPuQ+AlriaALnF1crALgBqv
	 6KDAzfos1ya5ves0NPFKb20LeUiqEFhv3HUZIVesXR+CsKNv8gnaGqmQPoKuBBwVrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243308;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N8xXNNJGJl+8AfNdcfRs6u/FJnITbasquO5nvYOjYzE=;
	b=UMq9mHb9jLWFraAo8Tm+gXN0hR7BHkCRnsYozcFJFmXbWiiH8bii3vZcIvmzyClwZRj/
	 tYRvrfPLdWK06LfnTYtRIOUH1ApOoGj/740ahDp+qDSio8TuSI2kDT5/j0GzWqGQ6hiL1
	 yPewVmOrrSEwxwf3RnikBd+gIO5F/3qO0h6aawmdnRIsmL3AbTq5MEHfR0d/AIvPD1Bra
	 2nkVy9jdGzVLRoVCJUBZCE84d1uKEjF50SJEdSi15aWi6WDAH+my7O0j5XlgpvltEg6EC
	 5g3XykMrlbI2UWMGK2wl/yx6KepnPJ+3C55vzXO/5xuMXSwOJqVD/Q/ZCnWJDa6MCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ngc9spPv;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AAF606A680;
	Mon, 14 Dec 2026 10:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AAF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ngc9spPv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797243305; bh=N8xXNNJGJl+8AfNdcfRs6u/FJnITbasquO5nvYOjYzE=;
	h=From:To:Cc:Subject:Date;
	b=Ngc9spPvFB+QommvRi9uotU0HkYX20bHsO+hrLj9B8tk5sO3rw3DnQpzgjELXNOVa
	 FpzastA80ze3MGxG+ulOaeCFlq4xa655DKlwC38UJEPZJNTE+G7LiNqlIRHuopOG4z
	 AVNddbbW0e442agcx+J0wQqEB0nyUARACjw3L+PE=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 3BA0889C; Mon, 14 Dec 2026 18:14:58 +0800
X-QQ-mid: xmsmtpt1797243298tewra0d23
Message-ID: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQb7FOxH2XPzT/nH236Ty9IAu5rQvNgNLsoIdMLniH
	 Oo2853PMh4sqSE1cQYpdhS9QnJz/ZPfoU5BHblJjw9W+2GIuwdbjBQKuMii8MkgiKEWJ2qvrw6j0
	 O5GXjhOsfrgVK2fG9m/fZBOkL15hXwJ7TDHq4wP8GXXMVMZ47BYIqMIexN1t64b9xQVPpx3pf5+8
	 z+C6FO1jkNEjRWl8rEt6x3q4Z93FfIHER9I7RwUcqqYbo4voTndmWUjPKv0tDITN1LZbFE3LsJYk
	 TeCpwNWzGnedfsx0SpPVyKvlzArOSYn5g6Lp223XjOKae/jUNlLcmZfQU0D2g7agCWTa5f2VKwLN
	 lzBGHPJ/iSa4tVUcRBTYNEiV2Pg4tFx5sR9HHvJ2xLzW7pMQIBwgWPxyJPc0ygXrcjSGy59VqvET
	 PKQJccv3ZUudkniqsha06b2NKOk0k+PRXG4iYqdSVPqMjMv2Y41BBYOzIJ/HKwFYUXJo7DYct+h0
	 TvfclkJx1YmyjxxrR5qdaSMde1CLsCOm/NfS2+k8Sumbj428DYYFVK8kjOQmkItfiLGAIzQ2xcRn
	 8tsSs7AHbJSwepADx9CfWvul9zIqx3TwMBG5xcpWwarqNlY0KErg9qgN2gJVq86a4dfdOn/TTLgj
	 5Kcr0OydHnQJLJp4qt5u7LVPUvFeXKUKeR++aKqzqyiWj+mcVw1UN/MYQY+mt+keLzrl28NZ18Gk
	 5aM4Lt2Nqa7P6tIiiC5iPFpqtK7sWQ9LuPN1rL+4QItLL/SzttLIlIFF8xgrIojPE6uQPrFqCC5b
	 ba9AMatI1S6tyQ30MtIkBwsJkVgIRGhmb8TLpr3pWcY8y79otZ4b40Ye6YkLXLframDDNJ1D4nN+
	 +9sl3OVHu17ZFcnyMrw4bbCm5TF8QrMoIeHHm4C1nDvB43CdmgBIjPLI/M2RA3PZ+MNZuvNp2SoQ
	 c+hnu+m1Bi0EHccGAjQC49saBO6SLrYNQS/OvjBa9jt0RJynWh+QnQMYZ4wQvwSu5y1nIrWLklUw
	 /YkMjTfHmD/uJzSDyj7nsQnbE/ifrde4z2+LXMkCB+vycOKx0w1eKhuQrxcW2dYWfwctDY5JtmEJ
	 +PwjsvrZMvkEiNhepVQNOwZdNKwF6NlPW/YnaF
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Jingyi Sun <1045704958@qq.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()
Date: Mon, 14 Dec 2026 18:14:56 +0800
X-OQ-MSGID: <20261214101456.109465-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In cpr_interpolate(), temp and temp_limit are declared as u64 and
divided via div64_ul() and do_div(), but f_diff is unsigned long (in
Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.

On 32-bit architectures where unsigned long is 32 bits, both products
are evaluated in 32-bit arithmetic before widening to u64 and overflow
whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff = 100 MHz,
uV_high - uV_low = 100,000 uV, and max_volt_scale = 2,000 uV/MHz,
temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
2,431 uV instead of 200,000 uV).

Cast f_diff to u64 before multiplying so both intermediate products
are computed in 64-bit arithmetic.

Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reduction)")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/pmdomain/qcom/cpr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 4e86ffc85a5b..a8aa3d889979 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -1005,14 +1005,14 @@ static int cpr_interpolate(const struct corner *corner, int step_volt,
 	if (f_high <= f_low || uV_high <= uV_low || f_high <= corner->freq)
 		return corner->uV;
 
-	temp = f_diff * (uV_high - uV_low);
+	temp = (u64)f_diff * (uV_high - uV_low);
 	temp = div64_ul(temp, f_high - f_low);
 
 	/*
 	 * max_volt_scale has units of uV/MHz while freq values
 	 * have units of Hz.  Divide by 1000000 to convert to.
 	 */
-	temp_limit = f_diff * fdata->max_volt_scale;
+	temp_limit = (u64)f_diff * fdata->max_volt_scale;
 	do_div(temp_limit, 1000000);
 
 	uV = uV_high - min(temp, temp_limit);
-- 
2.43.0

