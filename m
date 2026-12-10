Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914878;
	b=sXnDyhYLBwjW7A9T8nQi1N33GSuCuhtD1H1EJB6+2AVS5/CGo44RkwFydP4feyjQsFwN
	 5rZSqb8tV/g0G+GOAil3du/eU+EWTtiCyc+Tiv2ftQMl7ahSujMS1VSb3kJ9U/JyZepUE
	 021rqKSjhtcMw/9EP5X2qvRVfPJOEIN4NV7osMawBCKzjN1MmoYLvaEwtZvVfj3PkwZaV
	 Vw0LjdM9z1AVlfl6IY4bqsfd8g8VchnrVz4QfPun+a9iIHfS+2n70pA/HJ6E3rhXTc1ha
	 fzQtqIfx4yoa6lWBgcjVFQyl2i9Tao8Jqij/IesfRTUAmI+hH4XniXHHPKdHYi64Zfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AZQnd8cP2E3s9Ryh4FHWMOVxOlGh9Q+DTKz0DY6L9Vc=;
	b=2biy9tgiFQ+HvKWTl9AXL5lhjzvZSwn95VogH3Wnoop/PdFjN1xCqJ3CLRzv3jmMzsx4
	 x+2DbAA4JzE95edUZjDO6HTijVSYOsSlarBrH/ToNtwAPmaC+8J3I18DgfTn1pBrJkzD2
	 y1hapM2/J2cxUCJQCmLhWNWRznYH+eqicLdaEYBIMNwu9ZLG3pYuaF/L6raGGUScnx9Kd
	 IthsD5M3GlTsc6KgDk+soi/U3xaymO0PuHsm6ZMuJtmLfBFUxRtSY//FdfDbRYg1uaglW
	 K7bQown/LiSSjqeWMer5eh9ziB4ZhTp2TZAKEUjgp1rg/x/9uCjVA+ka4Ovt8GdCDKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc9Em4yY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EAC606A33F;
	Thu, 10 Dec 2026 15:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc9Em4yY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796914878;
	b=2GLC/DorU6dsB1B+VklyxbaMPlqH0L3UD40h0VNXDE1gkOrpFOV604QYc0Fq9nG12rNU
	 +yQb0jp22uz/EKlFI/bll0SPVPM4gfRozi1GpZ8R8nqr20JEbz3/TAnJRhsQje3w2dOU1
	 7mENItmI5S73IWi+LefKJCV9CsmxYAjsVSpHE4CwBcbcB4F0DniFJ2+pBTLcU+r2SSvXk
	 56MD1z5ShvbUFMyN/rdsUY1RqjyqKGSeJ+IAuUREFMpGOcjWSrZPzyKbQUDsFR/s7NrvA
	 OTdpM+Z8be2Q8xsCRTEyGxrbXqNYnvwkuqwiKMVq1CYb8QWzmmhW7PAzWa1jpXk/tUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914878;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AZQnd8cP2E3s9Ryh4FHWMOVxOlGh9Q+DTKz0DY6L9Vc=;
	b=F3qvY4PCRYqbvkzL1K0bIw0lxhKXXvWRsN5qN/NoEALdsCEu9b94ZzD5Wqtk5+N13T3f
	 Ko1r4GYAz8SXyEhnrI5qV5OTGS4AfY6mzDST9olqWMfUCKCCxR1FDM6ZiW/pkTqLxWhJq
	 7unLzlRZF7FMidV9Ik9n79HyIrqzfz7Oz/bPZ5XEdWfmYdE5ZrUGlSAFmECtH0G5+qviH
	 3W7KWO8xHZpa9bmt41aeq+oXDK4qEwrjVXyeyvSfaPHxL9phMmqeFFBVzFgv5OJYSadTW
	 cp5qJ9LJw2/LuTW5+Jmfuix/Yv1CfO6x6ZNN3x2yrNi6BhlfDrHz34cl1KBR/T6ALVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5348B1F00A04;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914877;
	bh=AZQnd8cP2E3s9Ryh4FHWMOVxOlGh9Q+DTKz0DY6L9Vc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cc9Em4yYT61h6++5MfyuNT+6B3DpaOZtnhS7x7YaomkSo6ootcQFbw+G3l9iCOOP5
	 OvjkmOEUwiiXMOflwMV/NqmI+jixGcV27GFof2K24GF4ju3SDV0Czit0kWALHZ40Gg
	 TFhHLPe+kmRh5qUl9DgeG0u/eEhHfN9L4midN2X2d/7nd1Dp6+WKtzfbwOY0Eeqq8x
	 a7jVe1evr4D/w9NOak8djUr+DdlMOU+h1bB7RzZXyjqcvn5XBlx+epA/8o/daPCGLB
	 4YHyRigmC/6UuZ+so1S1l0nyqf47RyNL18qKvmbqx0IP2OnrK1JvqGGtcFwUxlpB+c
	 Vx6u60GZOKNRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D321B52117;
	Thu, 10 Dec 2026 15:01:16 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 23:00:59 +0800
Subject: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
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
Message-Id: <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
In-Reply-To: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796914875; l=3684;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=Mq6akVhEzKHtzr0pIxY4gs06rIvRFgrAjQh7YRq/QLM=;
 b=3m4Z+qfKRCeDWbJvz303QuwjdlFJXRk9uNWj8BB99b7gvp3gzCNY/nSlBHtJniBBBmPo/gDKv
 a4oeiJB2LAwB6P5wEi6XHdrPnpSkShm+8yiMk6RipiWbO28EuGyJ7MG
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

The OPP core supports configuring multiple clocks through the
config_clks callback. However, frequency-based OPP lookup and
initial current OPP detection still assume a single clock in
some paths.

For multi-clock OPP tables, use the first clock as the primary
clock for frequency-based OPP lookup. Keep the single-clock-specific
helpers unchanged, and use indexed lookup for initial current OPP
detection.

Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
This is needed by users such as CPUFreq table initialization
and Energy Model registration, which use this API without an
explicit clock index.

The primary clock is used only to identify the target OPP.
The OPP configuration callback remains responsible for applying
all clocks associated with the selected OPP.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/opp/core.c | 18 +++++++++++++++---
 drivers/opp/opp.h  |  3 ++-
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 4ccce7b6afcb..69a872522da4 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -769,13 +769,22 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
 					assert_single_clk);
 }
 
+static noinline struct dev_pm_opp *
+_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long *freq,
+			u32 index)
+{
+	return _opp_table_find_key_ceil(opp_table, freq, index, true, _read_freq,
+					assert_clk_index);
+}
+
 /**
  * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
  * @dev:	device for which we do this operation
  * @freq:	Start frequency
  *
  * Search for the matching ceil *available* OPP from a starting freq
- * for a device.
+ * for a device. For multi-clock OPP tables, the primary clock is used
+ * for frequency-based lookup.
  *
  * Return: matching *opp and refreshes *freq accordingly, else returns
  * ERR_PTR in case of error and should be handled using IS_ERR. Error return
@@ -790,7 +799,7 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
 struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
 					     unsigned long *freq)
 {
-	return _find_key_ceil(dev, freq, 0, true, _read_freq, assert_single_clk);
+	return _find_key_ceil(dev, freq, 0, true, _read_freq, assert_clk_index);
 }
 EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
 
@@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device *dev, struct opp_table *opp_table)
 	struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
 	unsigned long freq;
 
-	if (!IS_ERR(opp_table->clk)) {
+	if (opp_table->clk_count > 1) {
+		freq = clk_get_rate(opp_table->clks[0]);
+		opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
+	} else if (!IS_ERR(opp_table->clk)) {
 		freq = clk_get_rate(opp_table->clk);
 		opp = _find_freq_ceil(opp_table, &freq);
 	}
diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
index 9eba63e01a9e..59f6df40e2de 100644
--- a/drivers/opp/opp.h
+++ b/drivers/opp/opp.h
@@ -182,7 +182,8 @@ enum opp_table_access {
  * @supported_hw_count: Number of elements in supported_hw array.
  * @prop_name: A name to postfix to many DT properties, while parsing them.
  * @config_clks: Platform specific config_clks() callback.
- * @clks: Device's clock handles, for multiple clocks.
+ * @clks: Device's clock handles, for multiple clocks. The first clock is
+ *        used as the primary clock for frequency-based OPP lookup
  * @clk: Device's clock handle, for single clock.
  * @clk_count: Number of clocks.
  * @config_regulators: Platform specific config_regulators() callback.

-- 
2.42.0


