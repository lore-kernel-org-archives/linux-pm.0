Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942667;
	b=tJRc0G0aFEpytNhUEEqY0QDnvXZmLRw2Ey0xgkTPLLOHE/Svok5mi7SPvBUPCFFNavl4
	 XDNyxYoEbdOwQpDtFKTIAyuqJqpbMRAGUm7paejkvWIEdY43loghg9JYeJozmlHN8KRlA
	 iS/eAFt2D4kmBPCTAgEzYjrx9wEVeY0W8IXSyPe9ccNcfL0OyXzcN6AH0dIVenLcEZLvv
	 iLzly0lptfbhx0WtKRhwtFtBAJo9LLnzjbnLUOyWskCC6r0FtLgUrYn+tQVKNxYqMgZaS
	 zJ1/Zumb9FYX2v/MZVJ+aspt8JhjM81h750lKtP6loOs2W/Z8LaDoBo7q9Li4O0+Ltw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942667;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JHErbPJ2rWZ326BJ1sZ7bWkXBO8uCJTWvuu05rbP04U=;
	b=Y9Z7thiyTj+kBdBS1asVTnvZMSQJsqovWyS/eqcMZVuf8WBzuQexSjWoc2E4QG3z7B5b
	 aJMUcwHKpDo1DuJoDXPJnjo+/lSAzR3Hy620vc53nm5PyTZloLyDhAa1jCr+N9XN/adfs
	 x4XF3So4X3tFoxGI7tTNMsFZbtFeialFWwRncnR4bLTZUkUVStiQpMwZVuwswFXRTPryb
	 tY0l8WKO1CBtMP1BfjQV4DA61VQ0gAAXWby5hFTZv9ANyk4nIGW/1ZVUyqOVh2biLl75j
	 75anlO9oNCPVAxTcuZDExhHNPp35YZe+zAUU9/QFs6qxJV9BRO8K7GSKcaSD/YYP5Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HH3XhjwW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DED4606A683;
	Tue, 22 Dec 2026 12:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HH3XhjwW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942667;
	b=r6nrIl1UAJbjQSzCfiu5ccHtAlNmTABv2HTmbYyzI1JVnEhTcfR+S/aPm+6dxIMQiyrz
	 Mte72pNMMfXXeoyHnleudgbkWgGS9vZE8c2yzd6Y188lQRix96DiNNFoO9CI0Ok95cN1F
	 uMmUrxwzDOEbuXmpyJJiZ163DXLpQOc99SM7+y9wmBTnjlR0Tbu7hIPBAawQR3G1kv052
	 MD/K+saCUloTgwbvIgtACfK2bKSsI56opWeGsiuDwdbqAEqGay2Tb+APNPxJV4aTYCUxG
	 rh3tQEG3FAckCfEMqgAz1oxQ55VGrqLVZ8Rrh5NAzn382WLQEfqyeoXxr1RG/ib11Rg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942667;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JHErbPJ2rWZ326BJ1sZ7bWkXBO8uCJTWvuu05rbP04U=;
	b=DHymEhnKUUY3fGZqbPQKxUEUQMW8wxs5GlDa5JCL3V6+aQ+iI8SUXq1MhVrUOu7fi4it
	 +D41kZYDE5sBnlnAhbKzFqcd4/te70Wi7ykV/FnzJCp9Le0cqvjGOVjX9vSbxrjupgmpU
	 qUNJaj9EoyjUt+cVt0rfrhfF0jAzaYcm6slktjvjXhjuTqcGT0gERafagQNWi+kxkYyFm
	 w9IYfDWgP1vFC7Wb69SEd3B1GkDVsce8rx0fZvWxL824heOEAmqBcZIfAvYQh32hqPuHP
	 djVCWOx3zmB84agY9nNNafDzqj1sjmEyfx8sd/94kvSlQJVuuXe/4MxJh8h/6BO81fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4DE11F000E4;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942667;
	bh=JHErbPJ2rWZ326BJ1sZ7bWkXBO8uCJTWvuu05rbP04U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HH3XhjwWyTzkGwT4yTP2ZTdk2gCIm3lNnM4TVSwE6NsHf+JbXtzuHr6MZCdEJ5A2h
	 rRPX/yzAfFu6BTwXvkxgQ/x8jPo01Sk8al8zQFYFoxL+YiXZYj7scTyD4+UNAdWz/S
	 0dgDMttF+OmdFuSUyE9P+z8iJ1V1/zEkEtOGli5oxj9OnJbK9230CBBWMdH2AKWd1K
	 NpHmqSlZRUbN5q5J14fpscK01+TaNPflAqvN8lq1VQBAbgy9h9mtW5nhGafX6vjYiI
	 DIddcEvUOwzRUFqk3Yb4zGc4Xv3dlRTyIS1JIJojV7NsHvaiJ03MZde922Nu1Y3mPB
	 BdzS/Ud9OBKYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 555225679D;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Tue, 22 Dec 2026 20:31:00 +0800
Subject: [PATCH v4 3/3] opp: Detect current OPP for multi-clock tables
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
Message-Id: <20261222-opp_core-v4-3-56dd866779b1@amlogic.com>
References: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
In-Reply-To: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797942664; l=1676;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=Z7qGVTMztf0JHw1h0EaBWQ0LXbwVegt5KA3wpZ4Olso=;
 b=TmetrehdevIcuyKo28GXdKYZjfs0CoxTkYj1gLlXnmQ0MV45tPD7zgceysaV+CAhRmZw3nIUz
 F0Ds2FOUT4mA1mPewr8owwO4cDarjrgqH+lF1tlx8tC5wc6aK78Wijc
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

For multi-clock OPP tables, the clock handle is stored in
opp_table->clks instead of opp_table->clk.

Use the first clock in opp_table->clks to get the current frequency when
opp_table->clk is not set.

Use _find_freq_ceil_indexed() with clock index 0 to detect the current
OPP for both single-clock and multi-clock tables.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/opp/core.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 4ccce7b6afcb..b121dda0fce3 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -769,6 +769,14 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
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
@@ -1242,10 +1250,12 @@ static void _find_current_opp(struct device *dev, struct opp_table *opp_table)
 	struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
 	unsigned long freq;
 
-	if (!IS_ERR(opp_table->clk)) {
+	if (!IS_ERR(opp_table->clk))
 		freq = clk_get_rate(opp_table->clk);
-		opp = _find_freq_ceil(opp_table, &freq);
-	}
+	else
+		freq = clk_get_rate(opp_table->clks[0]);
+
+	opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
 
 	/*
 	 * Unable to find the current OPP ? Pick the first from the list since

-- 
2.42.0


