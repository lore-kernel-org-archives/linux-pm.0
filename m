Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836253;
	b=SdmZG/0L4pz5bvzIKlI6JVjPRspzDFNX568pYWcokoTfeR8wCWe5QTXLsvEDVQgCB5ir
	 Ca3cIC084PnPhx1+n8PoiNZXfA5ZAlRmCZOS6aqx2B/HkUPhlyse7F30qb/YV5Riu907f
	 ekAe8dJGwj2AypeuV1DRWODLWCNWdWUo7Ek00vykSyWZwdBRsyMaq++jmMsU+1Cvywy8B
	 ajA5HMMLpo6WJnnVRfriKgYyyZ1paRQL72XiSoy+zGkEqy0QZQg03xJ8jJLBFgT+v02cJ
	 pliAdZm9BKPT1WG3FXo58uMPY36LN4Mveg7DnhGMIDyNQSHYdgIHYorSNnsaHTXEQGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836253;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ftB5Fbn6A1lXsopLwNyx7l1hMOVPnl+AMeUz7M15/Z0=;
	b=bByI4jYzMIIGqSJqoT9doczfDsZbuGWWbypTafc7ypo8mORU5H2EkkAbZfAyO64YxU/Q
	 yNMgE87K4MUJJJjJ0kpL3c0MKXBY/Taw+tIO+RC8eeAAw1pSRNwePoEBNGPKtnO/A0z2c
	 4IjzCIUSnInvXBFdWoGImzfWtzxMAi+yl9KDa4doNqHz1TVUHBrToMnWGBEF6Ho8lD7XL
	 H+EJT3gTb91MDFDVx+/YbrNEGGu3plbQvOVyP1dQkFod/Ee6gBzcTlCfawTFvdyai7lu0
	 TrdRBTbqblxwl+8w7g1vWLUn6JdaIgxeDJ+J9wfOvozgrV3DCK5IsR/SbZYThGQpc8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BCGAZ6A7;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E176C606A31A;
	Mon, 21 Dec 2026 06:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E176C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BCGAZ6A7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797836249; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ftB5Fbn6A1lXsopLwNyx7l1hMOVPnl+AMeUz7M15/Z0=;
	b=BCGAZ6A7VVvH+2aFrPN+4AOvueimKG4gP7p7zbyf3hLNsupcP/y8KN0ULo/VvAdWBQB1QO+X7CLXvJJYMHsS7YYLWkuCi2SVHB0JlbTtzBBYGpYHCeavP5Bo2JgbJLYurG9o9puN7R0398NwkJkDhMHnN7NMXXBQCPrim4ix7IU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHnHUHV_1797836247;
Received: from banye.tbsite.net(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XHnHUHV_1797836247 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 14:57:28 +0800
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
To: lenb@kernel.org
Cc: rui.zhang@intel.com,
	patryk.wlazlyn@linux.intel.com,
	michael.hebenstreit@intel.com,
	artem.bityutskiy@linux.intel.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xlpang@linux.alibaba.com,
	qinyuntan@linux.alibaba.com
Subject: [PATCH v2 0/4] tools/power turbostat: Fix counter summaries, u32 output and --cpu docs
Date: Mon, 21 Dec 2026 14:57:20 +0800
Message-ID: <20261221065724.620430-1-qinyuntan@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

Hi all,

This series fixes PMT summary clearing and average readings for added
perf and PMT counters, restores u32 truncation for raw output, and
clarifies how --cpu affects the system summary.

Changes in v2:
  - Clear all PMT counters between intervals (new patch 1).
  - Share the delta logic and extend the average fix to raw PMT fields.
    Keep interval deltas for PMT residency and document both cases.
  - Add Rui's Acked-by to the unchanged u32 fix.
  - Clarify numeric --cpu selection and the scope of CPU summaries.

v1: https://lore.kernel.org/lkml/20261124032723.157254-1-qinyuntan@linux.alibaba.com/

Thanks,
Qinyun Tan

Qinyun Tan (4):
  tools/power turbostat: Fix clearing of PMT counters
  tools/power turbostat: Fix average format for perf and PMT counters
  tools/power turbostat: Restore u32 truncation for raw counters
  tools/power turbostat: Fix --cpu summary description

 tools/power/x86/turbostat/turbostat.8 |  18 +++--
 tools/power/x86/turbostat/turbostat.c | 108 +++++++++++---------------
 2 files changed, 57 insertions(+), 69 deletions(-)

-- 
2.55.0

