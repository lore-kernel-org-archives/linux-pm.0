Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269151;
	b=Xzzg2pasxAmRCQsHxWE94bpDG0LPa2C9zrILAJrg1fTqD2kT7sgDJlBUg8xl0wr8GQAP
	 zgj8yB4OCoXiy8KrsG76NEw6Vby8hrbiy2D/zCIDl7RvGjCo/QaqoWhj7TFH7qPJ3VQtd
	 SClBC08HJk/UyB5j8INNMQqsW2AybVQ5ImvYHF2av+R2QkyZTYuk2JmlS8SkhHEQ2tTB1
	 BadC8sz6KH7jUDOAuWMnEf8VJY3n0cs5a+N10xdiOvF2XQaXodMqii+BnOOl7RFPOGRSd
	 pNwXHALZmG6ZkR2fooIj8YECnrwnulOdk2vuDdBkNZWowArhzpIC1wr+Tr2gFs2NYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269151;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=blEO32N6p+D18qnZp4Cbyw2MjATQb+MOP28gHLBkiM8=;
	b=AHYxLO/4z2ha1ft5OdkNSeCewvL1qY9pxRT0kuZBszntmo/DiZAU+t7064+/GxR3COmG
	 Iwbtp/+i4bNk7JEYnocqpN4tPQyLUoXGgUDqtpCj0dKFTssfX+S5OFrDo9TKN7MZq4V4f
	 WdX1tjyP7zzE5rGKqIZQ0jsSYCi1Lc7ODqTBCYxssF/Y8TgrdWQvacQL10LyffnnXhvJB
	 ONq+rtVCpmGLL1bZkm62wGjK/uUgKKUSS01D5jU4bIyAiBs+JTr5abrBoE4PRdo9SaeqX
	 h7f1RaFRaFFVmZRJEt6Ja5Oz5J6eAHcyK6S6vkbagmL5LA8I7ZyqDdlkVjUeJc+r5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6B9606A32D;
	Thu,  3 Dec 2026 03:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3f5BW5BBrQaVFAg--.18528S2;
	Thu, 03 Dec 2026 11:39:02 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Nishanth Menon <nm@ti.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Tero Kristo <kristo@kernel.org>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hari Prasath G E <gehariprasath@ti.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] pmdomain: ti-sci: skip unrepresentable power-domain IDs
Date: Thu,  3 Dec 2026 11:39:00 +0800
Message-ID: <20261203033900.60325-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAB3f5BW5BBrQaVFAg--.18528S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFWkWw4kur48tr47AF48Xrb_yoW8ArWxpa
	yDta1Svr4kXF4Utay8Ca48uFy7Kayftry7Ca48Gw4jvr1DXryDWrsYqFW29rnFyrW8tF45
	ZFnIqFy8Zr1q9FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9214x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUyMKtUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

The domain count is the largest DT ID plus one. U32_MAX cannot be
represented by that scheme: it wraps the count to zero, but the list
still carries the ID for the final table fill.

Skip that reference during collection. Valid domains can still be
registered, and the existing xlate range check rejects a later lookup of
the skipped ID.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Add Fixes and stable Cc. Skip just the invalid reference rather than fail
probe after other domains have been initialized.
Previous version: https://lore.kernel.org/r/20260722041142.95204-1-pengpeng@iscas.ac.cn

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/pmdomain/ti/ti_sci_pm_domains.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 50898dc43310cf998660cd93e3b9f5488cc827d4..ca7444a5259d67eb55b4dce78729cac7d3e60f09 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -248,7 +248,8 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 						   "#power-domain-cells",
 						   index, &args)) {
 
-			if (args.args_count >= 1 && args.np == dev->of_node) {
+			if (args.args_count >= 1 && args.np == dev->of_node &&
+			    args.args[0] != U32_MAX) {
 				bool is_on;
 
 				of_node_put(args.np);

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

