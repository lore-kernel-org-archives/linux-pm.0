Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347139;
	b=R6imiDE79ABKgXq4cFUoNhfoYem0F7epaQFey02vG3L+LQBwr2PmRAJJoFEJG7qV7V8C
	 a4WxU9KRDC5B/rp+o/CpMjvCtlU//TFJaXrJP8ZzPT0WViFNifiYhr3OiZQnX3j+Vgfvc
	 JGKsj/JvHWgHWWcLlr3BBYm/du27OkAMaWNyzeKmJdA1mhGQhv74qJxLtD7TwY7Ka11Pr
	 Xhj/byGwYDSJSCHOshTNgjn0NrEoRiPHXSxzHoQnpR3D4h136hhQlIppoNi7CcSq+sWTV
	 dhwoI9F2cVsb/reuhh/Vq/EuSKD/wpWXzWb/D+MJKBFPsP+IhXPCmh5Hvyug8vHibqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347139;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tjQtN3rvU+7hFvnG12R9o/ODz5cLRaUqlyJOA1aquRA=;
	b=X9OHlnKI40xLERPJEKRTGS6PuQRXdvHZpKkfd8V99m49plu1ingX9Ik9Viod2erhSjIu
	 m6dSA0vf6hRFlnK4/QOppNk0/lP5O2+Lnuyq2SnPgParwPUXdBcd+DKFZv0TNAkMHl3bX
	 vX3SPE5OfCqDoOLPu4T8QckrXEpclc0o1n6DIpp8mt8nx8CkGQjCC3fOKNfgU9tblJNTr
	 pICN0PRAhnlwJ4Q9q4gAvDzEQn3rr1UgkiRgggEZmSkjPQuY5jc3/kzD5d8AOzcf2JmRA
	 rvShfWd9djSTmDIT4eQ/m5xP53KhUCSEXVCRAFPaP80NB4/z0IOfw4Uncjjfo3EuotQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RJyr8Ygj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B742606A31D;
	Tue, 15 Dec 2026 15:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B742606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RJyr8Ygj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 17120143D;
	Tue, 15 Dec 2026 07:05:35 -0800 (PST)
Received: from e123648.arm.com (unknown [10.57.22.48])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 740323F632;
	Tue, 15 Dec 2026 07:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797347137; bh=KFAd8MB4OT++Pre7tKJm+mrggxtxK4ua3aUxanvieEs=;
	h=From:To:Cc:Subject:Date:From;
	b=RJyr8YgjNDCOUcdpfn37kEVOHY2hlCdkiLO3emhOYuhBRKxdxyxzIEQ1if5is16Bx
	 1SLHncnQFVki96ZOa8QXJkiLPBz5WTrIKuC9XVaYRDpbRTN684F1iyZyA0qr0CuRSZ
	 CAUDezheJM1e3f3NN6NgETfurMNZ1k5o9ababEk4=
From: Lukasz Luba <lukasz.luba@arm.com>
To: rafael@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org
Cc: dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] sched/fair: Keep EAS estimates consistent across EM updates
Date: Tue, 15 Dec 2026 15:05:27 +0000
Message-Id: <20261215150529.304774-1-lukasz.luba@arm.com>
X-Mailer: git-send-email 2.34.1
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

Energy Aware Scheduling (EAS) compares the energy of a performance
domain with and without a waking task. A runtime Energy Model (EM)
update between these estimates can make the domain appear to consume
less energy with the task than without it. In that case,
find_energy_efficient_cpu() stops evaluating candidates.

Patch 1 looks up the EM table once per performance domain and reuses
it for all estimates in that domain. The existing RCU protection in
the wakeup path keeps the table valid throughout the comparison.

Patch 2 moves the derivation of the energy estimate from
em_cpu_energy() to the EM documentation and explains how EAS uses
the cost of each performance state.

Only patch 1 is intended for stable kernels.

I have found it while doing the review of Vincent's proposed v4
patches for EEVDF and EAS modifications [1]. This patch set
should go first and make a fundation for Vincent's later
changes as well.

Regards,
Lukasz Luba

[1] https://lore.kernel.org/lkml/20261211141119.1442608-1-vincent.guittot@linaro.org/

Lukasz Luba (2):
  sched/fair: Use one EM table per performance domain in EAS
  Documentation: EM: Explain how EAS estimates energy

 Documentation/power/energy-model.rst | 53 ++++++++++++++++-
 include/linux/energy_model.h         | 88 ++++++++++++----------------
 kernel/sched/fair.c                  | 20 ++++---
 3 files changed, 102 insertions(+), 59 deletions(-)

-- 
2.34.1

