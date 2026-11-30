Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079413;
	b=yxwtyiOKC67KVQaxuRz8wm/TiIXXh1spXoZBldY4xWNWFSk99RP9c+ARIpj4K7ed3E3i
	 wk/dWEFoG4GAThOoZjABoFUQhm4KQBGDUm+N7D3+TeS6WVUH523N/oT4uHtiUUNlAaorx
	 QXVz6ShzfyYrG42uVoUHmcFNmg00FGktAKNRq7x1h4VSZk7oh6ufIxc5QhJgs/EurD+dj
	 N212rqiV5WcpjhoLHQ8LQdLh9umCfwRQEqGLogx1VS/n64uRh65BLook4iIx8wGiGeqU3
	 D3k8vnnbp1lHO1esMUReH4x14zfCpIbd7fbimufAGHwBANwJp930kX4wlrlqXsY2Evw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079413;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U9ZH2Zjahrg7d9iXC4aqmwnu3dyVjceleorXkx8Ejw=;
	b=iPnUWN5CibK5YEImzA9GNLerW1dOUX3kmC6hak58Iq0kcNmVWv8MVi5W5cuCv74zN4pW
	 h82RNBDXQSI5nq8KFvneVvrZ6LusO005FzXS3S7e1iP+ZkBFcQXTWtGw5I7HL1WyZ/bJ7
	 uXb/nXB5Dq8sNsdm2hi0z4MdUTUDTQ/H3PBD0+e7NThWLpbaKr7iegoOoIDQOonoLm3Dg
	 dmnIag+0fmejRex0/8GOPcLpEkorV38bqNvtkfrIvfzfl7G12ZaHSYRws6gF9fD0UOxOz
	 3Q6L+mWek7J+92GwlgjSPvdpTTq+21sB6Jk22KWfyb6hSsqr6gDBtLo4VFxp6BSr43g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIl2jrZr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A656606A31A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIl2jrZr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079412;
	b=mwLKYEghuKcZ5oD2GPV6tKIMZF5IqZre+rPWeJVgoeFCKocDFokxWR93czoCzAw1Ww30
	 9G36pONKAON34gqNx6MiKFOp7obbUkkbjXMPZiCRdanP+sC8fOCIZRDyY1YzuVPkaMKDn
	 dX3rorCq0EBwKN+gj1XySFe0eFPBnUOZ+eOpOoXtg7JSFkjs4bw6f2cipItYA5qwscyo2
	 2IERw3hTMxEP9Le1ikF4ZHaZcewgZe9Gv+HtGvKJ4fP1S5AwkCk9XOc0o7fzj9+MUmT1m
	 C5VlkwR4bs7VIcnKik5zS8wf8/mGF57Odmx5HGonrFSZlM/oNCZ6muSy+Lds3ZbRO4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079412;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U9ZH2Zjahrg7d9iXC4aqmwnu3dyVjceleorXkx8Ejw=;
	b=r7gwIeZTNB9LJhGIebXPgNY10GlTkI8G0JUtxrUIo6zYM+cp03+5+YBy4s7NOZVfAIt1
	 jq8rolsV+EpId1Z6Me2lYZQB9VkcDU4jk1qiQPMBPc+gxXa3xoxX1ChnHcymD9HaVWZ4N
	 Vao8/+MNQw3jo+H2R8Kh91Eim/edKzyhQfyqbTRP3+EZBfQQhSY+C+A7Eam9yRiNv+wIB
	 zIO46Dxhb4ER0s92iqV6Hv1xUv8bNmZLszOWUADiceGeSBr6VAAmD5ctGbKVvcEyCb0Vk
	 zu3A8axO/q733fstcvltttdcNBWcjjthhvT/o1hrCw2dDJpKGpUrmRHLHmSIqkHZt+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA5D41F0089A;
	Mon, 30 Nov 2026 22:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079412;
	bh=4U9ZH2Zjahrg7d9iXC4aqmwnu3dyVjceleorXkx8Ejw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UIl2jrZrgSt4Dc7/2Mym3LeUyK6Y7QNcp04xmhs+ZuyqVfsjgZhDtiMLc+bjTh3qe
	 BmOQkABokS2wNo1EKpNAsIkOXjXhZu0v9jryPjTNLsv3KecD6nFLce58FimIOBjSoE
	 Nb50vM88HG7o6ZhuQ46997tHmZ7G6t+Q+r8di8V2Zvl+9FFtYF8cHwgppeZqsFavKF
	 SqNQkYg56lQ+lB/OPG+R3ZxxYYaDr751lNY9LPnY0wpbMeRU3CCt5DiwL2LJsYJP9y
	 2o7uZQbxpLo2BwPR8t8bqhdkNZGxHd6lpwj6WNz41i7cSf8zYYRURfGPv4e6moxNr4
	 NuREGGgBRx5Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55F454EAAB;
	Mon, 30 Nov 2026 22:56:49 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:56:47 +0400
Subject: [PATCH] power: supply: ab8500_chargalg: clear the workqueue
 pointer on unbind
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
Message-Id: <20261201-s2p-d94-v1-1-b3b2febd3778@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4as0s9ZEJw3hKmJBOxgLmg4iEXdXL
 L/kf+8CocgkUKsLIh0svC4JJlPgpm4ZSbNPBsyxMAYrLRi0r6x2pbEFosv94CHVIdLA5/fUtL9
 l72dy2zuH+34A4tL0w2sAAAA=
X-Change-ID: 20261129-s2p-d94-c714622c0dfd
To: Linus Walleij <linusw@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079408; l=2125;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=9vdBP7dXERniYm21++F4oR0/Smit/1A2p3Ziep4YUBs=;
 b=oGvsgAc9rz9jvarpajP6EQKFmRIIsnKZf9DtgBDh82JCrcvBldBoFLNYIs0hYQZ5G4i5yMY1o
 qp8xrbX6pEmBLWubzCoDnovo/vDOI1adlLJqDEV3hFcBPhSjX4weyxf
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The chargalg power supply is registered in probe and stays registered
when the component is unbound, but ab8500_chargalg_unbind() destroys
chargalg_wq and leaves the pointer in place.
ab8500_chargalg_external_power_changed() checks the pointer before
queueing, so the next supply change after an unbind queues work on the
destroyed workqueue. ab8500_chargalg_resume() queues without any check.

Clear chargalg_wq after destroying it, which is the state the check
expects before the first bind, and return early from resume when there
is no workqueue. A supply change that races with unbind itself is not
covered.

Fixes: 1c1f13a006ed ("power: supply: ab8500: Move to componentized binding")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/power/supply/ab8500_chargalg.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/power/supply/ab8500_chargalg.c b/drivers/power/supply/ab8500_chargalg.c
index fba6ba90eecd..64bfd11c1dff 100644
--- a/drivers/power/supply/ab8500_chargalg.c
+++ b/drivers/power/supply/ab8500_chargalg.c
@@ -1687,6 +1687,10 @@ static int __maybe_unused ab8500_chargalg_resume(struct device *dev)
 {
 	struct ab8500_chargalg *di = dev_get_drvdata(dev);
 
+	/* Nothing to run while the component is not bound */
+	if (!di->chargalg_wq)
+		return 0;
+
 	/* Kick charger watchdog if charging (any charger online) */
 	if (di->chg_info.online_chg)
 		queue_delayed_work(di->chargalg_wq, &di->chargalg_wd_work, 0);
@@ -1759,6 +1763,7 @@ static void ab8500_chargalg_unbind(struct device *dev, struct device *master,
 
 	/* Delete the work queue */
 	destroy_workqueue(di->chargalg_wq);
+	di->chargalg_wq = NULL;
 }
 
 static const struct component_ops ab8500_chargalg_component_ops = {

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d94-c714622c0dfd

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


