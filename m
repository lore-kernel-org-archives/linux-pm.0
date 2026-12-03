Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314440;
	b=336Uq/r6DZzziNpSg+8l41xM92FnqeqPysD0Qn3Tmg4DmU7XW6TqIDjcNKZU/dA2v706
	 pHJ7YNGdM5DNt/TMiDfkxksQLl8cmZZDvQjLnVUbfOHPLPF4bHyWfFSYeFIg87yG/astf
	 WAb8/mXt/FZZnj5eXYWFqk2baJs+PfXeLBfZm6SgF1RFWARKW4y4eh0UMP1cVXtGdBWXN
	 DlLIBVQAHcEiCrI7McF7JN/SKbrLVoo66yVc/0kwSBbXk2OhZP6Bi98rshZxPJpBH6zwh
	 oEyqZa2WpUcQ3iGX1tIm5GV78LqrAgnHPVU2gZX3aiZa0wKaSC12vF6HQYT82U7Ft4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9oJMLoczgizkZrXsuO5InyQQBYU6tEQ4lH4Pffo1M0A=;
	b=ctASm9OKfELFimbPKLC9904hiC45AfNkl40SHmDFvjfizJFX8wlKHUm4T99iKfAugJ6F
	 uTiWYmyvjH9/gCRJLhrvL15aKtyre78Bos+m3XX8cpzUxrV0dBX+CJf5ux8Lr0M/Zaafz
	 XqZjJquj4ycjRzqAXYBexG79JhpntLsSAQip+IBR0MdU6nlVKxPgCVsQegQJWSmM+VXFu
	 IgitLxC9PpvsYQVJseojq4Q7zDshfm5gSuDhptZ40Pot9TvAPcMIUjlcWwPPT94tbgiQO
	 NWmA5UrCfvwnkzLUFxfDfOQ6Cb0E9buALkqEAuqnlD2qpd6Y579gk8y8SJ6xVKQvXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWxnrh3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7B8606A322;
	Thu,  3 Dec 2026 16:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWxnrh3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5F81F008A0;
	Thu,  3 Dec 2026 16:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314440;
	bh=9oJMLoczgizkZrXsuO5InyQQBYU6tEQ4lH4Pffo1M0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WWxnrh3vIn6FhywY/Uo9WBQ7CYpbubKsh70DZe/cdNbtoAXS1XeHTPNYZdMXIPA5V
	 oqP6PCiyXfVgL1Z6+mV4q+S2sh57fq86ExywyyGSsYUfwdDACgXftmjYH5+I46PJ2N
	 tqEZZP30Y6+4aYxMcBNoupNJVb6xjD4k/GLbOL5e9xKHabidJH28f88Fpo87kRUjbC
	 usptPgtkP0YYrNub/CZZTIyGNfT97p/YmYhXhc1NNixsQW2x/h7L/+tO3mVpQKG5ad
	 HJd/i0FcwHjou7MF1o70ALahCuAPUhxT3CQQsyHGIJ5ttgDLem6FV9lB3plsEPtc5A
	 214FvinGpA84w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	Anton Vorontsov <cbou@mail.ru>,
	Ian Molton <spyro@f2s.com>,
	Rhyland Klein <rklein@nvidia.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 06/10] power: supply: core: Pack supplied_from densely and bound writes
Date: Thu,  3 Dec 2026 16:12:27 +0000
Message-ID: <20261203161316.319090-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203161316.319090-1-lee@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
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

__power_supply_populate_supplied_from() stores matched supplier names at
the sparse firmware reference index (i - 1) while independently
incrementing psy->num_supplies.  If an earlier referenced supply
unregisters concurrently, psy->supplied_from[0] remains NULL while
psy->num_supplies is non-zero, causing __power_supply_is_supplied_by()
to dereference NULL in strcmp().  Furthermore, multiple supplies sharing
the same fwnode can increment num_supplies past the allocated array.

Pass the allocated slot count to power_supply_populate_supplied_from(),
pack entries densely at psy->supplied_from[psy->num_supplies++], and
stop before exceeding the allocation.

Fixes: f6e0b081fb30 ("power_supply: Populate supplied_from hierarchy from the device tree")
Closes: https://sashiko.dev/#/bug/linux-a0295e92-ec18-42a6-9e66-60792792613b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/power_supply_core.c | 27 ++++++++++++++++++------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index de15314ef954..7488c7b94f40 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -219,10 +219,16 @@ static int power_supply_check_supplies_by_name(struct power_supply *psy)
 	return 0;
 }
 
+struct psy_populate_supplied_from_data {
+	struct power_supply *psy;
+	int max_supplies;
+};
+
 static int __power_supply_populate_supplied_from(struct power_supply *epsy,
 						 void *data)
 {
-	struct power_supply *psy = data;
+	struct psy_populate_supplied_from_data *ctx = data;
+	struct power_supply *psy = ctx->psy;
 	struct fwnode_handle *np;
 	int i = 0;
 
@@ -232,11 +238,13 @@ static int __power_supply_populate_supplied_from(struct power_supply *epsy,
 			break;
 
 		if (np == epsy->dev.fwnode) {
+			fwnode_handle_put(np);
+			if (psy->num_supplies >= ctx->max_supplies)
+				break;
 			dev_dbg(&psy->dev, "%s: Found supply : %s\n",
 				psy->desc->name, epsy->desc->name);
-			psy->supplied_from[i-1] = (char *)epsy->desc->name;
-			psy->num_supplies++;
-			fwnode_handle_put(np);
+			psy->supplied_from[psy->num_supplies++] =
+				(char *)epsy->desc->name;
 			break;
 		}
 		fwnode_handle_put(np);
@@ -245,11 +253,16 @@ static int __power_supply_populate_supplied_from(struct power_supply *epsy,
 	return 0;
 }
 
-static int power_supply_populate_supplied_from(struct power_supply *psy)
+static int power_supply_populate_supplied_from(struct power_supply *psy,
+					       int max_supplies)
 {
+	struct psy_populate_supplied_from_data data = {
+		.psy = psy,
+		.max_supplies = max_supplies,
+	};
 	int error;
 
-	error = power_supply_for_each_psy(psy, __power_supply_populate_supplied_from);
+	error = power_supply_for_each_psy(&data, __power_supply_populate_supplied_from);
 
 	dev_dbg(&psy->dev, "%s %d\n", __func__, error);
 
@@ -326,7 +339,7 @@ static int power_supply_check_supplies(struct power_supply *psy)
 	if (!psy->supplied_from)
 		return -ENOMEM;
 
-	return power_supply_populate_supplied_from(psy);
+	return power_supply_populate_supplied_from(psy, cnt);
 }
 
 struct psy_am_i_supplied_data {
-- 
2.56.1.911.g883d8bcb20-goog

