Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076783;
	b=OXTLuf7p3+bEOZrSdbNRRRnK7fucmBHpN3w2rKMqsLv9MIfQNbxD6C3k30h/hjagK2jt
	 PeDZ872ZwHujvycgpw124AYUTLKjz3QGYH4d+ybEmnx2HdkZjkB8Vlxot65zY/+Oa+mxu
	 nOR5E/30HQEENBjpbM8bXySf5wD+bZAe4WnPbrDRQOtE4yPWr9LOqFf+W0jty9EmnD8jO
	 c1H1nm03lC3Au/d98cUeA9HsaMWdm5T8Jyq3CmwYAw/xXwe8TlZrkzxodW8aHPzi1bw5s
	 omHTuCVTW6OaJgUA6Ij07xFl5hbbA3zspwKMrdF5wOdz0sNK8r3vS5xYDj1Enjm9jgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076783;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=4EOiAQUHzohvpgZp25H78gdQ6CpctmXK28uenLCB4/E=;
	b=sJsPlKvDyQ7gi/jhLINWsDWpBIYlZfE5Hr2xe+j1KVQ340XtCYkeG85vrjh6Uj3UaliC
	 LrnSJo4pHGZ5MnMImUf3R8UxHSeYvQJHqmngBHaCdJQsjuP3yUh65aSSftu42lsb+Nh+y
	 O2v1Cs2bUUjMshsY2DOiHRE0kAC7YHP87R84Cu+OCCVS7I4cjUYcdvxniRvJaQnhtGhFU
	 2hNPDFmtboRPnRdhh/O1QzgmiFjaoHPFgJdkDrVtxJv0IHTMmfikyW6nkEzPwcBvjSteo
	 9CEMuB5U/wCFqj8phHD1tyGtwCS5pPh7vqwipox9QlPLrVIm9oeL8D0A13Q0EiItllw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NDZz5xEu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03449606A31A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03449606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NDZz5xEu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796076783;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=4EOiAQUHzohvpgZp25H78gdQ6CpctmXK28uenLCB4/E=;
	b=NDZz5xEux7hAONAEBmpOJ3DLnqTmbW6RDa9rqhbhdN3TLqA8US9JP6LIZOfLCIoQjANoel
	4DYVV0L9kjSZJ1uoRU7OcdqcTvnxejQj8JxR+LVmfNBfsFViD2RhWlp4cdjebhLvFYi4mv
	Hx1NPgC4XgFYSA9xNn4siMR7HK2vXBg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-312-KFXiiwz0MdWww6SsD3fGpQ-1; Mon,
 30 Nov 2026 22:12:58 +0000
X-MC-Unique: KFXiiwz0MdWww6SsD3fGpQ-1
X-Mimecast-MFC-AGG-ID: KFXiiwz0MdWww6SsD3fGpQ_1796076777
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BABF91955F78;
	Mon, 30 Nov 2026 22:12:56 +0000 (UTC)
Received: from dechen-thinkpadp1gen8.rht.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E5DE7428;
	Mon, 30 Nov 2026 22:12:54 +0000 (UTC)
From: Dennis Chen <dechen@redhat.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Sumeet Pawnikar <sumeet4linux@gmail.com>,
	Mateusz Gwara <mateusz.gwara@secunet.com>,
	linux-pm@vger.kernel.org,
	Dennis Chen <dechen@redhat.com>
Subject: [PATCH] thermal: intel: intel_tcc_cooling: Add Meteor Lake and Lunar Lake CPU models
Date: Mon, 30 Nov 2026 17:12:08 -0500
Message-ID: <20261130221208.104391-1-dechen@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Meteor Lake and Lunar Lake support programmable TCC offset via
MSR_IA32_TEMPERATURE_TARGET, like other recent client platforms, but
they were never added to tcc_ids[]. As a result, intel_tcc_cooling
fails to probe on these platforms with -ENODEV, even though the MSR
supports it when not locked by firmware.

This was reported upstream in "TCC cooling on Meteorlake" and
confirmed by Zhang Rui, who posted a patch adding these IDs, but it
was never merged. Arrow Lake, Panther Lake, Wildcat Lake and Nova Lake
were subsequently added in separate patches, leaving Meteor Lake and
Lunar Lake as the only recent client platforms missing from the list.

Add the missing INTEL_METEORLAKE, INTEL_METEORLAKE_L and
INTEL_LUNARLAKE_M entries.

Reported-by: Mateusz Gwara <mateusz.gwara@secunet.com>
Link: https://lore.kernel.org/linux-pm/163ff391dc6d4f828ecff95e87f5003d@secunet.com/
Signed-off-by: Dennis Chen <dechen@redhat.com>
---
 drivers/thermal/intel/intel_tcc_cooling.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/thermal/intel/intel_tcc_cooling.c b/drivers/thermal/intel/intel_tcc_cooling.c
index 75f6fbec2530..158bc047a6f5 100644
--- a/drivers/thermal/intel/intel_tcc_cooling.c
+++ b/drivers/thermal/intel/intel_tcc_cooling.c
@@ -65,9 +65,12 @@ static const struct x86_cpu_id tcc_ids[] __initconst = {
 	X86_MATCH_VFM(INTEL_RAPTORLAKE, NULL),
 	X86_MATCH_VFM(INTEL_RAPTORLAKE_P, NULL),
 	X86_MATCH_VFM(INTEL_RAPTORLAKE_S, NULL),
+	X86_MATCH_VFM(INTEL_METEORLAKE, NULL),
+	X86_MATCH_VFM(INTEL_METEORLAKE_L, NULL),
 	X86_MATCH_VFM(INTEL_ARROWLAKE, NULL),
 	X86_MATCH_VFM(INTEL_ARROWLAKE_U, NULL),
 	X86_MATCH_VFM(INTEL_ARROWLAKE_H, NULL),
+	X86_MATCH_VFM(INTEL_LUNARLAKE_M, NULL),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L, NULL),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_R, NULL),
 	X86_MATCH_VFM(INTEL_WILDCATLAKE_L, NULL),
-- 
2.56.1

