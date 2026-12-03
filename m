Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307776;
	b=kwYvXkn58JIe8BdaGPBwCaQLQVhTjuCFo2xMoVlOQQgzEzD9mt35G7NIA4mpH66hO018
	 WHnHSrN6dridn9noWf/CpEdt3vJf4rI0zqi6EiruznTHQ7/CeV2+PlkNYGqPtF8L7jh7H
	 U6AIaLZcDViFNqHhIxMW/bmfqTaNLRrdqJGJSDQq627e9eUUSGtn0lgRV/N0uRjyrGZ9V
	 SsRf5yjV6aspQKMRI524qDkatqAzFaAPenADUCHchC06Id+QNaKxzuUgCRkkdFkdgcFZg
	 pyC5ezyv45dKWpiQe7ohZ2lHvRM68YCr28XsgnCLEJEwCY8J51i9dQEtBPWWdMKND/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307776;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=zz+zzbty0R5/ea7LExlx2TSUWbnab/aW9kLy9WpzbUE=;
	b=1FbiwGw1hLOuXqHo2Xqab8Bg+QoC05YbyDN9T2HLGsLTVYdoQHdhIRhoqvGxYGD+Fdq2
	 17vRZ9LL1pTRfoIggrsRBEIOGSmmVukxdxjbovxCm7rysKpzThPXrnjs3yEMLY7TVM9G0
	 F9wpLi9y+25gezsbOc9a4SDtsk71s3SVdxbY/YYjO4ENbNcRqPFpQKMYRwN+sU0v1Bj8I
	 xHDWplfu4sw7y/PRNQ2oijj3BxxGKSsGd5Bd3l7hNFpvv1EfoIygxDrNlfsXrLKLuF3Cv
	 mKgcy+toa2AdjHR6DE/YPWAgsFHO7wnAibZTTmsSibWB+P3QIQEWMFdewcb4jIVyJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b="vRvO+/EF";
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00391606A322;
	Thu,  3 Dec 2026 14:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00391606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=vRvO+/EF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1796307767;
	bh=Qg7E+DNdNYztCvJeF3836pZ7xmsqEWEDfRrJ/3KLoq8=;
	h=From:To:Cc:Subject:Date:From;
	b=vRvO+/EF1mkeRgZVARrayYAmfdnjKH5NIcLieTQkK4aAHwiLzj28dvk9+LacunsHv
	 9lI2J0mG1TQl2g33yacFO9oelG83AuAAtlUdu8LYLEX3aHX8WNH/1CtXmYKupqV8Vz
	 W2pNewboeItJ0HrBlOvzPM0K96gRiR1lXMKEo+aj8rF7Kx6IOgrFx/bCvgaipUZQ5t
	 J+E1fDvdeCYnt2ZSpKjPxAJiRpq6GVs1So1qenr7abVWcpQlcmgS/p+Pky9NUb+PXQ
	 68nfyetuLIbkZfUN5yHgfND9RZn80X/S1ibhvmv1wp8H92ueu/AGULIUxvs9K0Vwmy
	 kA6QZMDRagwRA==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 1A1F725036;
	Thu,  3 Dec 2026 17:22:47 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 17:22:40 +0300 (MSK)
Received: from DESKTOP-D46TNHI (unknown [10.198.22.30])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jgGzz51sbzF92;
	Thu, 03 Dec 2026 17:22:39 +0300 (MSK)
From: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>
Cc: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Len Brown <lenb@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org
Subject: [PATCH v2] powercap: dtpm: Fix power limit distribution below the minimum power
Date: Thu,  3 Dec 2026 17:22:15 +0300
Message-ID: <20261203142216.991-1-mdmitrichenko@astralinux.ru>
X-Mailer: git-send-email 2.54.0.windows.1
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
X-KSMG-AntiPhishing: NotDetected, bases: 2026/12/03 13:47:00
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: mdmitrichenko@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 137 0.3.137 b38bf689564ab3736c649271a1585df5cebd87d6, {date_rfc_vio_soft_silent}, {Tracking_uf_ne_domains}, {Tracking_from_domain_doesnt_match_to}, sashiko.dev:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2;lore.kernel.org:7.1.1;astralinux.ru:7.1.1;mail.astralinux.ru:7.1.1, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208107 [Dec 03 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/03 13:04:00 #29029511
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected, bases: 2026/12/03 13:47:00
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

DTPM represents the devices supporting the power limitation as a tree
of nodes: the leaves are the devices themselves, like CPU performance
domains or devfreq devices, and the intermediate nodes group their
children.

When a power limit is set on an intermediate node, __set_power_limit_uw()
distributes it among the children proportionally to their weights,
which __dtpm_rebalance_weight() computes from the maximum power of the
nodes only. So when the limit is close to the minimum power of the
node, the share of a child having a high minimum power compared to its
maximum power can be lower than its own minimum power.

For example, with a parent having two children, the first one with a
power range of 80-1200 and the second one with a range of 400-3000, the
parent's range is 480-4200. A limit of 500 gives a share of about 143
to the first child and 357 to the second one, below its minimum power
of 400. As the second child can't go below its lowest performance
state, the actual power of the children exceeds the parent's limit,
while it could have been met by giving 400 to the second child and 100
to the first one.

Moreover, such a share is lower than the power of the lowest
performance state of the child, so set_pd_power_limit() in the CPU and
devfreq backends reads out of the bounds of the energy model table.
This out-of-bounds access is addressed in the backends by [1], which
is still needed, as the share can also be too low when the minimum
power of a child is stale, e.g. right after a CPU of its performance
domain is brought online.

The power limit of a node is never lower than the sum of the minimum
power of its children, so a distribution where every child gets at
least its minimum power always exists. When the share of a child is
below its minimum power, give it its minimum power and take the
difference from the siblings, proportionally to their headroom above
their own minimum power. The distribution is unchanged when every
share is at least the child's minimum power.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Link: https://lore.kernel.org/linux-pm/20260612062536.9147-1-elazarl@gmail.com/ [1]
Fixes: a20d0ef97abf ("powercap/drivers/dtpm: Add API for dynamic thermal power management")
Cc: stable@vger.kernel.org
Signed-off-by: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
---

Changes in v2:
- Use mul_u64_u64_div_u64_roundup() when redistributing the deficit to
  avoid overflowing the intermediate product and the rounding addition,
  as pointed out by Sashiko.

Link to v1:
https://lore.kernel.org/all/20261006151519.126065-1-mdmitrichenko@astralinux.ru/

Sashiko review:
https://sashiko.dev/#/patchset/20261006151519.126065-1-mdmitrichenko%40astralinux.ru

 Documentation/power/powercap/dtpm.rst |  5 ++
 drivers/powercap/dtpm.c               | 68 +++++++++++++++++++++------
 2 files changed, 58 insertions(+), 15 deletions(-)

diff --git a/Documentation/power/powercap/dtpm.rst b/Documentation/power/powercap/dtpm.rst
index a38dee3d815b9..997664da7ac75 100644
--- a/Documentation/power/powercap/dtpm.rst
+++ b/Documentation/power/powercap/dtpm.rst
@@ -99,6 +99,11 @@ When a power limitation is applied to a node, then it is distributed along the c
    |
    `-- pd2 (w=486) --> power_limit = 1519mW
 
+As the weights are based on the maximum power only, the share of a node
+can be lower than its minimum power. In this case, the node gets its
+minimum power and the difference is taken from its siblings,
+proportionally to their headroom above their own minimum power.
+
 
 Flat description
 ----------------
diff --git a/drivers/powercap/dtpm.c b/drivers/powercap/dtpm.c
index b7a65e543f193..5870c6533bd47 100644
--- a/drivers/powercap/dtpm.c
+++ b/drivers/powercap/dtpm.c
@@ -195,6 +195,28 @@ static int get_power_limit_uw(struct powercap_zone *pcz,
 	return 0;
 }
 
+/*
+ * Compute the share of the power limit of a node given to one of its
+ * children, based on the weight of the child.
+ */
+static u64 __dtpm_child_share(struct dtpm *dtpm, struct dtpm *child,
+			      u64 power_limit)
+{
+	/*
+	 * Integer division rounding will inevitably lead to a different
+	 * min or max value when set several times. In order to restore
+	 * the initial value, we force the child's min or max power every
+	 * time if the constraint is at the boundaries.
+	 */
+	if (power_limit == dtpm->power_max)
+		return child->power_max;
+
+	if (power_limit == dtpm->power_min)
+		return child->power_min;
+
+	return DIV_ROUND_CLOSEST_ULL(power_limit * child->weight, 1024);
+}
+
 /*
  * Set the power limit on the nodes, the power limit is distributed
  * given the weight of the children.
@@ -226,26 +248,42 @@ static int __set_power_limit_uw(struct dtpm *dtpm, int cid, u64 power_limit)
 	if (dtpm->ops) {
 		dtpm->power_limit = dtpm->ops->set_power_uw(dtpm, power_limit);
 	} else {
+		u64 deficit = 0, headroom = 0;
+
+		/*
+		 * The weights are based on the maximum power only, so the
+		 * share of a child can be lower than its minimum power. In
+		 * this case, the child gets its minimum power and the
+		 * difference is taken from the siblings, proportionally to
+		 * their headroom above their own minimum power.
+		 */
+		list_for_each_entry(child, &dtpm->children, sibling) {
+			power = __dtpm_child_share(dtpm, child, power_limit);
+			if (power < child->power_min)
+				deficit += child->power_min - power;
+			else
+				headroom += power - child->power_min;
+		}
+
+		/*
+		 * The power limit of a node is never lower than the sum of
+		 * the minimum power of its children, so the headroom covers
+		 * the deficit except for rounding errors.
+		 */
+		deficit = min(deficit, headroom);
+
 		dtpm->power_limit = 0;
 
 		list_for_each_entry(child, &dtpm->children, sibling) {
 
-			/*
-			 * Integer division rounding will inevitably
-			 * lead to a different min or max value when
-			 * set several times. In order to restore the
-			 * initial value, we force the child's min or
-			 * max power every time if the constraint is
-			 * at the boundaries.
-			 */
-			if (power_limit == dtpm->power_max) {
-				power = child->power_max;
-			} else if (power_limit == dtpm->power_min) {
+			power = __dtpm_child_share(dtpm, child, power_limit);
+
+			if (power < child->power_min)
 				power = child->power_min;
-			} else {
-				power = DIV_ROUND_CLOSEST_ULL(
-					power_limit * child->weight, 1024);
-			}
+			else if (deficit)
+				power -= mul_u64_u64_div_u64_roundup(deficit,
+						power - child->power_min,
+						headroom);
 
 			pr_debug("Setting power limit for '%s': %llu uW\n",
 				 child->zone.name, power);

-- 
2.43.0

