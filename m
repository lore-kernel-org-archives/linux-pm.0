Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903905;
	b=DRtZEBr3aImoXegkfamAfPnJ/c28I/hTcCU+Vjdgaia4zMGpKqqTafz75R/Ey3oTrXzA
	 mS7s6eQqPSBERicAzS04BWu6AJnIWMyFMR9wf962jzmKHXvRzkd2KvyvVyPIKIDdf/hKW
	 rO7V62o5YCTSbIMOsfl4YGJU41u7IC2zEjOiCdB1xqpq+c965iEHYcyXa3YS4kHecqBeU
	 cQ6+r8vYTiYTtVkIltDF7lkmz6OKuWhjCaiTY+KdST9rYCEEH1FvXCPdDRh6C9wwxFN7Z
	 e+HbM6uspcaJgW/fLoPCKTha3ytVPw7lgPt8clI+JiyqckZ/5Me4U0E0TIGpGPBKS7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903905;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Yxoq69ceP6F6CdLLFMo22/68zg7WhnLTO7VaNy4qzK4=;
	b=Yo6haz72upre8GbrJawCx1EKVrGUGkAm1hw6ndQKEvbmq4L2aBa14bNnAZDAN6KdHekL
	 NZiGNha5+l5kpM0ki47CwGi8Y2bZhRoBAyXKZmtk/628HYMcnVKoGAkrsQ6hcFd4IuFCV
	 CYaw+V7yVKeVXuf+8BKwoWc2gsKhSLefG29eyCItok2PACuYXSc8VepRGjjC/edthiccL
	 y3wKsYf93nKDvxgTDfM9kauLWdlnfoALx0OfXgR2uUG/EYeglCvoeg06SxnoITZM9XMr7
	 9gh/UlPiTRj9NDbda+Gwz+G1hkZLrADfNjjlwFePOdgHZBE2dUK8V7aT2qIW9hckggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U7WKfURN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NMjj4saP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4613A606A68D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4613A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U7WKfURN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NMjj4saP
Date: Thu, 10 Dec 2026 11:58:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903903;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Yxoq69ceP6F6CdLLFMo22/68zg7WhnLTO7VaNy4qzK4=;
	b=U7WKfURNonmkDO3g8uC9e30KM2eIRDpJWmclBv5G0/fIgoQHvBEaUvE0awlzR7o8a04m21
	VN42gwdFYZdD4u9FPMhMRdtxZwwVDM+DcLqW+erHxvZCuD/ACbKCsQqUOpHmi/K/2mlSTC
	rE9YXwnYG04u7UNqQDfEz2uHFXAe3dWO5ennfiH6MJbSCihfgrKbQLrCzXWL+gUwDAG5Gp
	Db8JposrfKBwHHzvzwVgK50wSMTPv6Qv5Kx44LBDnZlYQNZBKMotQfXJ0ewh0FDdefjBlu
	UaLmwQmoIqvb0gUxz6FYNpKMkI6VpltWa9NRy4wBar+6ACMMA1mvQWLDFuKyhw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903903;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Yxoq69ceP6F6CdLLFMo22/68zg7WhnLTO7VaNy4qzK4=;
	b=NMjj4saPLxSKq9RDAEmsizs6fe05T/ODm9mQXq8sP6vVS9unGPFCkio9JiTbqBiKGvjBVQ
	XJH24As4j5O4FNCg==
From: "thermal-bot for Brian Norris" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Drop excess last_busy
 update from docs
Cc: Brian Norris <briannorris@chromium.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261203114105.1.Ib8882402e2091df5a6c7206c844ab1d74cb594ae@changeid>
References:
 <20261203114105.1.Ib8882402e2091df5a6c7206c844ab1d74cb594ae@changeid>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690390201.2286038.11357516927233056931.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     6b353cd6e9869f0bdf3d82212ac9eb166ea93110
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//6b353cd6e9869f0bdf3d82212ac9eb166ea93110
Author:        Brian Norris <briannorris@chromium.org>
AuthorDate:    Thu, 03 Dec 2026 11:41:02 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:32:34 +01:00

PM: runtime: Drop excess last_busy update from docs

rpm_resume() already updates last_busy on all successful resumes, so
there's no point in a .runtime_resume() callback repeating it.

Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20261203114105.1.Ib8882402e2091df5a6c7206c844a=
b1d74cb594ae@changeid
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/power/runtime_pm.rst | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime=
_pm.rst
index ad700b6..5694565 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -704,7 +704,6 @@ Here is a schematic pseudo-code example:
 		lock(&foo->private_lock);
 		/* ... resume the device ... */
 		foo->is_suspended =3D 0;
-		pm_runtime_mark_last_busy(&foo->dev);
 		if (foo->num_pending_requests > 0)
 			foo_process_next_request(foo);
 		unlock(&foo->private_lock);
