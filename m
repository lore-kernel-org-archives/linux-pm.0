Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407870;
	b=5kdxNYGiJcHOfLIMPcEfVC6NqiE2/K/VEcchZfozX9uJYlRA4om4YiSx2j1UgMzKaNag
	 NQOsK8TkluOx+crXlwvdatXkzbFTgk7g1pNMrQIEjKDn4kWDj16mAOe7DDnLKMxJCMt+U
	 C33Ubaz9au9NH5CMa0Ys/fjfjVXK2BJxKNsVZJglULXRCM1blrpy5Z7Ab6EEZG+7HQ7YN
	 POx+CqhHGax2KUuFHA0DvHWaJ8veA86gxhdH0av+VI7z0zlrd1n1QCNsaUihu+V2ua5n6
	 lqKFht+cHlytP1DFk0oEr1aD+bBrHD47VvS2auQBisrf83jssvhaoXYogYnAYQOHg4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407870;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lEP796vbmLY//ak9Za3JT/kHF9jPcIgvbtQ5E0I/sj4=;
	b=fClvo2qE2R4iWwMuAc40m9Fg0smXxl0yr9wLpluX76qI7enz/+G5ZhA4V2h5OZjTi/ag
	 EAg3le2Qo8Kyt2rKqdR9+83x/qHT03MN9fua6V4DIinc1lEuECvcmdjM8ZQL1mCsWCcpK
	 +28V2omAm9CBQLWxUnz2h3kK+auj0BiNDD2EofM+RAmbG+n+xkkHCYAWC4W2CioEqzVc4
	 F/K+Q8dgGjE6iHk3+x6IDUZ6V3WEMSv8FJFzvBw+JZbqWD7YrR1bDeLmg8PeSn/+K0Rhb
	 sClpANZbpel2r3FOnwDAnH2aftK4g01xTPBH7x4iG6PcfkmHLQQ8e2qMBpxX4z8qLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=GXP5zhxq;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9FF606A31D;
	Wed, 16 Dec 2026 07:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=GXP5zhxq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=lEP796vbmLY//ak9Za3JT/kHF9jPcIgvbtQ5E0I/sj4=; b=GXP5zhxqSUKfcVYex+DWlUfexj
	o1quAsPnqTkJ5mmdrPAiqlItyuGeI6id7AF4Wu2ZF0XxUweUL10UcrgD9D+OVEMHP2xw0aQaR+RNf
	E6BORoAUU2A9uipcESUMMCeQcTBIpL9UDVJG6yBP+454igbrXYn2M31dI8dvXxr3rTfe54lecmCN6
	fZSydJAPOu5pzoQgd2X9CYWLzCF5Kbn9A6sQliDxfcH0HqavYPxInP9dqtoyoqWd4CXhvVhOkARVu
	0PcfZrP51WOaCJBLOK1OKKzUIH/Jvg4rstWFfrOnSFcTjHs9BI27DyhbB/vxCUC4Z9VHDs6orKDUJ
	QiKIy1tA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjtJ-00000006qNh-0ooH;
	Wed, 16 Dec 2026 07:57:37 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 1AB31300462; Wed, 16 Dec 2026 08:57:36 +0100 (CET)
Date: Wed, 16 Dec 2026 08:57:36 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Wei Wang <wvw@google.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
	Yury Norov <yury.norov@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrea Righi <arighi@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Fushuai Wang <fushuai.wang@linux.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Ilya Leoshkevich <iii@linux.ibm.com>,
	Johan Hovold <johan@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	Mel Gorman <mgorman@suse.de>, Mete Durlu <meted@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vasily Gorbik <gor@linux.ibm.com>, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v2 0/5] Expose writable interface for preferred CPUs
Message-ID: <20261216075736.GF2160990@noisy.programming.kicks-ass.net>
References: <20261216040428.1945148-1-ynorov@nvidia.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216040428.1945148-1-ynorov@nvidia.com>

On Tue, Dec 15, 2026 at 11:04:22PM -0500, Yury Norov wrote:
> On top of tip sched/core + [1] and the follow-up patch
> "sched/core: Ignore CPU preferences before relaxing task affinity".
> 
> The preferred CPU mask allows the scheduler to respond to external
> pressure by concentrating fair tasks on fewer CPUs. The steal
> governor uses this mechanism to reduce vCPU demand when guests
> contend for physical CPUs.

I'm going to keep NAK-ing this.
