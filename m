Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359620;
	b=knD8NAMBkNU7BZB6pSrfMoenbL1FMDebwMcM5bJ1WQeTHM/fpHmKAPcePjrqcPRPDlaT
	 7SRTHkGZ37Jn42fUps5O4hYh++7iaMoXhgW6CxxPCGMVLzIQevzn5ITtz20oRTOIDiM4j
	 a5zhpbgMgazyb0ceZNkXaV/19YcJzJ1LD6J9VqHeGlqwkDhA6LmGpGdThHJI4scRel7hE
	 E8nxi1bi1O033ttuzBDcsDLS4ORUkpER/9i0fzBFrXbz2hLAjnfZYF2SW79IzWaK9DB5k
	 QGgN2CHJ0gno0rwlV7Jzhob9lmALebtlWfqdlp+Rp6Ekyv1m4RNNkyxV5cpUTxbuWYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359620;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=QpMx/x+/ljirLApbYVGsPBelSmWwcBqKnYFk93g154E=;
	b=DiNWJd+n7QPJJ2rgX3gCl3QpAQ3VFBUyIZpKOZzJoVF7WbZA7JvLf/hH5p///QOFy2KY
	 XCEhrSOSVmbMSdfIYPOoSnngnUeUjwpuYoPyGpFgXK+DBMwzcalMCCEoWa/WzpjO5mTgp
	 UxIE1In1X0Y5HIpMO8kk1cVqAhYHQKMtytqI0FBrQNyJRXge5g4qDkFtIoCRVufIPvupJ
	 0z733iNfMmxGWU51zO5XturQmj1KiZeLH74UPwJfo5UKF8XSKiw8BLTFCt8shfZFMCDil
	 kjXlxvYhoXaufDqW8Utb2nFgrRulkBoH+osq865emjaAz55rrFKZcVUZGKih35kyfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VhmoKpGh;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1EE606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VhmoKpGh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=QpMx/x+/ljirLApbYVGsPBelSmWwcBqKnYFk93g154E=; b=V
	hmoKpGhJgPWN2OLlG09RAeWNHhiK+2onJfXijtrWy9gsuZiQ3EVrCC3VZjlwkHFg
	mlS4V3UmCi5LqGpb2xLFhpIAxGB4U8ViNWX0Ffa6gnlVEQYF5SUO5H1PRVVD5F/d
	FKJEKt/VZdeRBC2f8XYQtUMj04xdB520/s9QJUCumA=
Date: Fri, 4 Dec 2026 12:45:46 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Zhongqiu Han" <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	ritesh.list@gmail.com, sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
	shilpa.bhat@linux.vnet.ibm.com, linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v2 1/2] cpufreq: powernv: Fix use-after-free in throttle
 check
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <3b694d8e-b4c7-4e88-887d-15b9b5364213@oss.qualcomm.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
 <20261203153943.1001030-2-haoxiang_li2024@163.com>
 <3b694d8e-b4c7-4e88-887d-15b9b5364213@oss.qualcomm.com>
X-NTES-SC: AL_Qu2SBP+etk0v4CKcZekfmUwSj+s8WsO0vf4i245fO5B+jCfp8zsiV2NFGEr73dqwESSpojG4dChuzMtLTYJlcJI0aOtqaSnnG8LNqYQ2hgsLig==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <33d0ed0f.3f0f.1a23f5f6588.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:bigvCgD3n1x6RRJre917AA--.5827W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RrOPWsSRXp5rQAA3W
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkF0IDIwMjYtMTItMDQgMTI6MTU6MjcsICJaaG9uZ3FpdSBIYW4iIDx6aG9uZ3FpdS5oYW5Ab3Nz
LnF1YWxjb21tLmNvbT4gd3JvdGU6Cgo+Cj5Zb3VyIFNpZ25lZC1vZmYtYnkgaXMgbWlzc2luZywg
cGxlYXNlIGFkZCBpdC4KPgo+QWxzbywgc2luY2UgdGhpcyBtYWtlcyB0aGUgSVBJIHN5bmNocm9u
b3VzLCBwbGVhc2UgZXhwbGFpbiBpbiB0aGUKPmNoYW5nZWxvZyB3aHkgd2FpdGluZyBpcyBzYWZl
IGhlcmUgYW5kIHdoYXQgdGhlIGltcGFjdCBpcywgaS5lLiB0aGUKPmV4dHJhIHRpbWUgdGhlIHdv
cmsgbm93IHNwZW5kcyB3YWl0aW5nIGZvciB0aGUgcmVtb3RlIENQVS4gVGhlIHdvcmsgaXMKPm9u
bHkgcXVldWVkIG9uIE9DQyB0aHJvdHRsZSBldmVudHMsIGUuZy4gdGhlcm1hbCBvciBwb3dlciBj
YXAgdGhyb3R0bGUKPm1lc3NhZ2VzIGFuZCBPQ0MgcmVzZXQgcmVjb3ZlcnkuCj4KCk9oIHRoYW5r
cyBhIGxvdCEgSSB3aWxsIGFkZCBkZXRhaWxzIGluIG5leHQgdmVyc2lvbi4KCkJlc3QgUmVnYXJk
cywKSGFveGlhbmcgTGk=
