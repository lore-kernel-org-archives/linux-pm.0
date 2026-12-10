Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903886;
	b=rAb/cYSJ4fLU2UQHuImm4yMTEmppLZDUJR/jV9+mYHyTp1qJZq19IqzrPG7C2Pzz08Jv
	 yqKfh2K1cP4DPToj6XJkKUHZM9yuLgNLIywGkB3V3dX1HR3kT8btn/I3JjtJY5Kq/Fj1K
	 iUlgZpnGRX7buWWVzgE5kuhxu7YT8scXwLNDe4Be2ogweSVASIHPUhqAQu4Tv+Vc9thNu
	 3PAPCA3gk8QIcN01B9bcYo+CUZMfX+aNMkV0dSSy/1kFoDpLAHtdOZ35QfJyr4AXaty2J
	 O4G7WzIGYSvfyVYt6dVmi+n1vgD6q17g0tvZwL+D4x2ULMYOZpJPtnNHM9EZ2DkKQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903886;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TF6SFcLVOEyPivsrKkVE0V+aysgvZuLaFsS0G4K1RVo=;
	b=QPKKWUISqXe59McKQShFcBZgol61vXyU0YFbgVI14v2/uQwPvF0nGzTpMkFCxbSO5fOy
	 2/jS6YASbelvidDldrxcBHeiXQJn9Yms9lOdicO+1zQYck+WTHAIaJXPczaTLpJUi1K2k
	 AjoagdqkkiF1O+Po6BSACzA8J9DweqbN3FbawyXPlCLXmNEt6WjqZNVsDQj3XEggg2mRa
	 g9osJj2+Llk7nvTY4ZbvysYRxZgmllajXDYLAsjH7nZhyCguTsR9V9LKT8bIZI3I6/pzv
	 jAs0MG3vgXJFMkCBoKiA4Fn5bIibaQQ2kJlTsoW+kCDh6M6t0mAXgfwgpoeMKcPb3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ATQ9mhW2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Rm8wg9AT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67045606A698
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67045606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ATQ9mhW2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Rm8wg9AT
Date: Thu, 10 Dec 2026 11:58:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903881;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=TF6SFcLVOEyPivsrKkVE0V+aysgvZuLaFsS0G4K1RVo=;
	b=ATQ9mhW2GkoKX1pXHjpveUTPch8sMOT8iApIVE8DeNxQCoPGwmIXTizx2QMdrcBD+x791o
	WKXwXACbRlx7BiQ9J/67rzdkwQypvZri5mUvZNX50vM7dFqomN3Wze12rXcfaPwI/aC05p
	21dPwhb95+ovr4SqjP5XmAaRNR5RchjbMfp90loQWENO466IwnTeZJpqMbq89/+7F36tcu
	XUawW7gTmBDHQt737FZYNBH2VUjDlfrz80vzNqerMEBh6V2KguoLq34azAfc2odLgiE7YY
	+ypdEX81cANntng+rvQ3LyVjXL1jxTL5mx0dSHYtsjFhmBuVr44S8yXWyNDPPg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903881;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=TF6SFcLVOEyPivsrKkVE0V+aysgvZuLaFsS0G4K1RVo=;
	b=Rm8wg9ATCTm7+7vGU5fbbSIZ2Y33czv/WMvTCUOohEGrxYh033gmuH4oDvifArj1wHYuI5
	GI+Jnt1p6Tnp5bCQ==
From: "thermal-bot for Artem Novak" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] dt-bindings: timer: renesas,tmu: Add
 SH7305 support
Cc: Artem Novak <artem122novak@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 "Rob Herring (Arm)" <robh@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690388019.2286038.16018062843020129672.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     17c6cabbf5b2119ee21772ae537108cd38c21380
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//17c6cabbf5b2119ee21772ae537108cd38c21380
Author:        Artem Novak <artem122novak@gmail.com>
AuthorDate:    Thu, 22 Oct 2026 20:09:32 -06:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

dt-bindings: timer: renesas,tmu: Add SH7305 support

Add the SH7305 compatible string to the Renesas TMU Device Tree
binding.

Exclude SH7305 from the mandatory resets property, following
the convention used for older SuperH TMU implementations.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/timer/renesas,tmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/renesas,tmu.yaml b/Docum=
entation/devicetree/bindings/timer/renesas,tmu.yaml
index b122959..263f60b 100644
--- a/Documentation/devicetree/bindings/timer/renesas,tmu.yaml
+++ b/Documentation/devicetree/bindings/timer/renesas,tmu.yaml
@@ -51,6 +51,7 @@ properties:
           - renesas,tmu-r8a779f0 # R-Car S4-8
           - renesas,tmu-r8a779g0 # R-Car V4H
           - renesas,tmu-r8a779h0 # R-Car V4M
+          - renesas,tmu-sh7305   # SH7305
       - const: renesas,tmu
=20
   reg:
@@ -110,6 +111,7 @@ if:
             - renesas,tmu-r8a7740
             - renesas,tmu-r8a7778
             - renesas,tmu-r8a7779
+            - renesas,tmu-sh7305
 then:
   required:
     - resets
