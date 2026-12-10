Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903926;
	b=ZNkKd8K6kAB4zAoBUWKrVeV+y+HAEVnswAHgQmNT64Ukyu7agQWhITfueF0EKJlsphOm
	 NRJV4QTrdT08uYk0SJRbBgSPtrMEq6fxXoUNG43DXbQoZ4SI8eopvQMTEpJ/U1ITagthU
	 gwjFYinO9Cu1T2Lif2xMppD2eXLqN3nnBUkffKKEZKo3lJahZaDDpD+NumoDFbjpAlkUJ
	 4bTN3Isa0GEEhhpsSI/IH4Yw82IP4GJiwTqqTvoC8RjZZpP/yIB/5p4MvXcZdc4L/n6C0
	 DtanvvUr/qxXoXe/sT4VJO5ccJ8LazDhTDCV1brpMnsYV3wRPV1RAthFZ6ZD/QRcwoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903926;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=+yPCjZ4/saUrPLQao+WTaKSwbtGOYDTmdon30JFU1IU=;
	b=PUsB3qsuHcT0VH842i7e+5m5wLZGz53m5Swx7nL+KsZZbHS/cuMNBsxWSz2lOfQdCooL
	 um6rhyI5MV8DNpTT3N0ubAqvoEUNKPpoQOdQtCuGd05SWqqUSyMWzBItDXxdIDWjxqYZj
	 j8A4cbOJ3hbRfnTJ7OYFV8qQ/1vULG1OLhUv80KDd8wK1Wd1TKT/7Wl20csre7w9trke9
	 3qc82I5/2uBB+AwQ+VwCgZaKb5G6FEYCeQPYfIZWbX+dpYuWZ4pwfKkBxsf0Ju4VLgtfp
	 kBBwz2Nu+I75YqVtqHDXad6/60UykEUVbtBHYtfntLS0YVrPZKiCyMrms78zkok2q9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lcR2tSHz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8Du1WfDk;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CEF606A336;
	Thu, 10 Dec 2026 11:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CEF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lcR2tSHz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8Du1WfDk
Date: Thu, 10 Dec 2026 11:58:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903924;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+yPCjZ4/saUrPLQao+WTaKSwbtGOYDTmdon30JFU1IU=;
	b=lcR2tSHzTjM3jZpi2SJiO7fPNGrF0q+/RU9zeDcszuLKFTWGOQbmTQWgZfO9pFVGw4vUvi
	FZz3cGPSfHvjf2hzoZxnx4UpIGkWhQ6FVukCrK2pV2mCpTxkLNvrZ+HcVlGur/xe7DELGa
	QNIuBtGkK5ByeG47yiKoyayC7oGDC3pJyKmRKyKlnsXRY3coeWOP9mHtd9J7rj7LjSJSjk
	jpliLc2FJQGDCXJ09H4lm1Zdwk8P0QQO5x9Yz3owES9XfV5MhV3dOgAASZAPIswf+cVmcD
	4Qq4zUHls1gEaUNp/p91wxBHcejP5gI1ZMWf+HxT+Uj7Uhp/7b0pzclMLxRykQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903924;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+yPCjZ4/saUrPLQao+WTaKSwbtGOYDTmdon30JFU1IU=;
	b=8Du1WfDkEnKpx0OZ+YWbj2gpBuwcAfcfcx1Ji93qT/+IgWaLfGw0L2++xS7ttcDD0Hq1PJ
	pe8NDqb+4kAVQPDg==
From: "thermal-bot for Shubhang Kaushik" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: EM: Fix netlink performance-domain
 dump pagination
Cc: stable@vger.kernel.org, Shubhang Kaushik <sh@gentwo.org>,
 Lukasz Luba <lukasz.luba@arm.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261127-pm-em-dump-v3-1-c554e4376c98@gentwo.org>
References: <20261127-pm-em-dump-v3-1-c554e4376c98@gentwo.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690392304.2286038.4324827924887725722.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0035d3d07b94d9289883291860e726ed683f07db
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0035d3d07b94d9289883291860e726ed683f07db
Author:        Shubhang Kaushik <sh@gentwo.org>
AuthorDate:    Fri, 27 Nov 2026 11:05:58 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 21:37:12 +01:00

PM: EM: Fix netlink performance-domain dump pagination

GET_PERF_DOMAINS dumps performance domains through:

  netlink_dump()
    -> dev_energymodel_nl_get_perf_domains_dumpit()
      -> for_each_em_perf_domain()
        -> __em_nl_get_pd_for_dump()

The dump handler rebuilds its local cursor from cb->args[0] on each
callback. When the response skb fills, it returns -EMSGSIZE and the
netlink core sends the nonempty skb before retrying the dump. However,
the updated cursor is not saved in cb->args[0], so the retry restarts at
domain zero.

For example, if domains 0 and 1 fit in the first skb but domain 2 does
not, every subsequent callback emits domains 0 and 1 again and never
progresses beyond domain 2. The handler also advances the cursor before
encoding the domain and finalizes its partially encoded message on
failure.

Advance the cursor only after a domain has been encoded successfully,
cancel incomplete messages, and store the next domain index in
cb->args[0]. Return the iterator status directly: netlink_dump() already
continues a dump when -EMSGSIZE is returned with a nonempty skb, while a
successful final traversal returns zero and completes the dump.

Fixes: 380ff27af25e ("PM: EM: Add dump to get-perf-domains in the EM YNL spec=
")
Cc: stable@vger.kernel.org
Signed-off-by: Shubhang Kaushik <sh@gentwo.org>
Reviewed-by: Lukasz Luba <lukasz.luba@arm.com>
Link: https://patch.msgid.link/20261127-pm-em-dump-v3-1-c554e4376c98@gentwo.o=
rg
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/power/em_netlink.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/kernel/power/em_netlink.c b/kernel/power/em_netlink.c
index 1f68d45..077844d 100644
--- a/kernel/power/em_netlink.c
+++ b/kernel/power/em_netlink.c
@@ -80,19 +80,25 @@ static int __em_nl_get_pd_for_dump(struct em_perf_domain =
*pd, void *data)
 	void *hdr;
 	int ret;
=20
-	if (ctx->idx++ < ctx->start)
+	if (ctx->idx < ctx->start) {
+		ctx->idx++;
 		return 0;
+	}
=20
 	info =3D genl_info_dump(ctx->cb);
 	hdr =3D genlmsg_iput(ctx->skb, info);
-	if (!hdr) {
-		genlmsg_cancel(ctx->skb, hdr);
+	if (!hdr)
 		return -EMSGSIZE;
-	}
=20
 	ret =3D __em_nl_get_pd(pd, ctx->skb);
+	if (ret) {
+		genlmsg_cancel(ctx->skb, hdr);
+		return ret;
+	}
+
 	genlmsg_end(ctx->skb, hdr);
-	return ret;
+	ctx->idx++;
+	return 0;
 }
=20
 struct em_nl_doit_ctx {
@@ -159,6 +165,7 @@ out_free_msg:
 int dev_energymodel_nl_get_perf_domains_dumpit(struct sk_buff *skb,
 						struct netlink_callback *cb)
 {
+	int ret;
 	struct dump_ctx ctx =3D {
 		.idx =3D 0,
 		.start =3D cb->args[0],
@@ -166,7 +173,10 @@ int dev_energymodel_nl_get_perf_domains_dumpit(struct sk=
_buff *skb,
 		.cb =3D cb,
 	};
=20
-	return for_each_em_perf_domain(__em_nl_get_pd_for_dump, &ctx);
+	ret =3D for_each_em_perf_domain(__em_nl_get_pd_for_dump, &ctx);
+	cb->args[0] =3D ctx.idx;
+
+	return ret;
 }
=20
 static int __em_nl_get_pd_table_size(const struct em_perf_domain *pd)
