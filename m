Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334405;
	b=MUx70RCfbRztvgfJu8hRTTiEGItuRzTgeNiP+JOOOgMnvG3Ddv4I6xVPUFUv/2otzI9C
	 F61QNfi0GeIJ5HXN4lJ7r1GfaWJda7B5ARA8EmDpx+sgwxrerinhfdaAAgqCdA/0QzIPX
	 MniGRDxPgAuKAEoqHlrdKuy4fQeP4dSJQVe23Z1P9K9wL+ykp9EWxU5Sozd9y0AOMGDD+
	 jZjRLV3RTcD8sUTg4Xva58IHSnHZFBze4UdsdITO9rbb0djKaJINGl0U4qCkhqj3GHasu
	 3/QOHUO4Ak5xHVrFRI0+NYIrzJk7wcq2Duv0NEEtUaGUTtFo+4FvDznrE5SGTDrG8Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=;
	b=nb5ZsWi6ngIhFdIozBoWxpEBwMI+mqjgJnBqtbzcHU7uvYr/8NGWAbhoOCX1If2wA2+V
	 1KQI0OFnCwtMGZv9HEJ95bhraPGV+pmNQW9SHIRoXJu3AO4e2vQF3uftsDH5ssV0m1X+C
	 3MGCegA+JlAMCEvyw/HZzk9glQZe5JLih7k+92tsowYAqAo6PLFOZQJT2O0HapoqV1uyo
	 iMSiYzAsvAZINevU0bcDXiQfAn8dC57oxUuEgzdgB+6wheaXtdQTthv6l28XnPyLy182K
	 Wnw8K8ncSiY8scvciZhdpltrns/jZq2rIF5u4axklWgI87jjEgDHZt5ZCVGfu2R4WEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lPHDSRI8;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6D4606A322
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 21:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lPHDSRI8
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so172655f8f.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 13:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796334403; x=1796939203; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=;
        b=lPHDSRI84vjoxN3GQfwXdGjtz5RBUmXtWd23m2Xw1kyD4sshw2t9ir7VwkpPWoVvmu
         9Sc5i4H8SjU5afy29K0vrjzaAb5jRjeDcTrImftW2TOecIiRiGbzFs6Fu9MEHag1wqkm
         O5QPCwckmhTIwF+j0wu5kFV7pJUlNTUDx+fjpIDytZ1hiAxd3C2WwGV4Xh0Dy+ZjhjCt
         t763/mcax5nTsEDsy7y6Wu/avE2Db8EncRI9tGvog0oRzD4PyHCEuG5QDloAADOzwNil
         BTaSICWBeW5RjJue1z6M/tEjJ1txGEnSCJikYKdUH71mg5FOvikr/tkseZBhTBqZk7eG
         1WZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334403; x=1796939203;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=;
        b=JUi7OZom/uBwoePXQpIzXY2Db1Y5tAw4Oc6Z7iAg0oQob1kzDm7tErx4BzkgdtPEFG
         /Li2d/ijUWGWn2SA6oqv2meuILi9BppoiBwuU1Sg+nOYZL7LaIP8dsf4TkhbUgvzM4kv
         SWo3vNPrsCQc/Ladp8wHh8q7V9DYIXLDX8Q+ie1rHj1scwZnWjIgekBBBUSbkKsbnvtA
         nC73vzUcIgD/vit4ypRRQWmMMeEdmSAdZJFRuEFV+R5HA0zwY+pkKFKFxQIlUWhwAPsU
         ab65mI8XLa6e0Kj2MXlbH0S8Hc7yciwO24jtIMOM1iu4QoTIdcvMPzeWWh791XwlOYlp
         91ew==
X-Gm-Message-State: APuU4Z9X1GEICclBsGdvQBAP8CUTEBgq5Z2SkglTMZdjM82EEc7i6n/R
	A5T4Qz3KXJIv3W/vUHRvTOFkBjUOgRiQxUATOaIHodSWlodVVBEMyMpZjDjp5VADFPg=
X-Gm-Gg: AZFdTZfLpeZ/IvGzcFVpT/UmWzpbiG/Lv09eeDFVxPoyjODiRtPbvo2eNUJncS+NuqA
	a00cwADQ0WJyYeDkd3gevBfgqA6MbPs7r5OEmaFPbtbDIODuzk/a5K1BZsdzx0PBcaYzcktRjxN
	2OBQNlyaR4Y1H1QOnPiPRIqIcfcPW+o/az73QuxotjLLMTXZUswNtke4n+89xYjkJt5dVGxZdYg
	KROmOIzB0BzpbdYppjvnLvg2sJIMbhb9fhjwUIB1hgTfI+QJeEnVrN4Be8QBlNuTTtLNDI7f7ql
	+SRGQ3d54BYVonaqeZmYUkWOZDTPKXTvs7/TMswuFo+zAcJJYCXAOSJfKZ29tRQai99fz0w+aN1
	xAKlx7ZlI9SVEA3auqW0yW2L2VZe+GXaaoRm7wdA0wxdeliL9qXk+EQ6tUML+9CIHyzsDxwdW6/
	aZmXSoCDsauon3gJZ7DkmfbHN1Uz5nXqIJi37qGuEanyVuLmluZidbVPy1Gqoymgz7zvt37Kjq0
	i9HesUmUumcBGWihWqKvIPl3G/fmtcr694IjmWx/onZszdR84vXnvO/3vAOTTlFNXigsIWNvLi7
	c6Yvlpqp1N9j1vLEuQ7uH6qhO9DWtU4sNcm6Dg==
X-Received: by 2002:a05:6000:2889:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4d1e9c15799mr260997f8f.38.1796334403116;
        Thu, 03 Dec 2026 13:46:43 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm1739739f8f.12.2026.12.03.13.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:46:42 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 21:46:17 +0000
Subject: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA
 memory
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2AidCQXEW6UDNtB0wMCRVBv
 LvgO8A70aSqNAQ6UWXXpltGINMRlt+Uv8IaEQi2ty9j+4F3TcPKufy5pLilSTPHaJ1475w3Mzp
 CqfLR40nH93XddIQooGQAAAA=
X-Change-ID: 20261203-vim3l-npu-pmdomain-dd27e997791b
To: Ulf Hansson <ulfh@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

With only the lower 8 bits of the HHI_NANOQ_MEM_PD registers being used
to control NPU SRAM power, most of the SRAM was left powered down, and
jobs on the NPU would never complete.

Assign all 32 bits here, matching the khadas-vims-5.15.y vendor kernel,
and also matching G12A since commit b131329b9bfb ("pmdomain: amlogic:
Fix mask for the second NNA mem PD domain"). NPU jobs on the Khadas
VIM3L can now run to completion.

Link: https://github.com/khadas/linux/commit/26880f8932f5a03fce5481ddda29b2ec7ef45c1d
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 drivers/pmdomain/amlogic/meson-ee-pwrc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
index 338f70d77bf0..7560603cab4c 100644
--- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
@@ -199,8 +199,8 @@ static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_vpu[] = {
 };
 
 static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_nna[] = {
-	{ HHI_NANOQ_MEM_PD_REG0, 0xff },
-	{ HHI_NANOQ_MEM_PD_REG1, 0xff },
+	{ HHI_NANOQ_MEM_PD_REG0, GENMASK(31, 0) },
+	{ HHI_NANOQ_MEM_PD_REG1, GENMASK(31, 0) },
 };
 
 static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_usb[] = {

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261203-vim3l-npu-pmdomain-dd27e997791b

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

