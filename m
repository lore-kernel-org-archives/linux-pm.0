Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593995;
	b=KJjpesVpDrOMKLS0HZs+tAnS5APaQ7V8GAqk+ak5CyjM7w+j1Vt9CmzYTrlL6GygY3QG
	 HAe6w//OvxTlhCgnus0V83QGh1D7ZKcn47HXaDYKk48pg9i2Hm/ogdcNC2ssJ6N/KkSxS
	 RefVegonvlj6lR12jgZsWag5rzAV1CIiQyc899NBxX3sAgEGVgR7WxZrdqi2d363W8nds
	 S/pW1VNQnH3RKMjxJVkM2y1lIECbaa/nRE3nYHf8U1gCFl5LXqA7Eh0Y6+9BUrc/QeW2G
	 /j+6zoNWj3jf6BvrxbnvgTPP7YoiBqhVfC3/q7JYlHsaKyxS8nO92VALQSdkFDHnGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593995;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sSlHse4nt/I/5pDM/gloG2822uFRjxCV/kn1ighM1p8=;
	b=qsRUvgTcAL+fUs8g19gnZdE4Kv5OsTXqVUkOzboHK9n+FK1CLsxJwU6cdJj5yE9Vw+GF
	 ID/0ZJUMJHMIhcmteWBvZYhiZzhdolWJdmWs7pzyPTFKAjT/chTJSKBT2Xt+KSlneDIK7
	 a8JeBDz6hKEL4FBKYDBc+w9wY2ezpAahPa653SUw61yFdvDfnfqnIumlKnk2M0qx6RX7+
	 iHHhG4T6E4fcF9t7bi81A5OqpM1A46Q64N2ldM/QMNnAbtj0W/luYT72c52rAvvtJFP5Q
	 E881NuDA7DzynjzoGAx9krlruUWia+dkUB3SzPYLF3SO41hUNvwCHSOHZUsQeGScO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SvNSQlDI;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4DB3606A32D;
	Fri, 18 Dec 2026 11:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SvNSQlDI
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9541816F3;
	Fri, 18 Dec 2026 03:39:51 -0800 (PST)
Received: from [10.57.81.252] (unknown [10.57.81.252])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 040D83F632;
	Fri, 18 Dec 2026 03:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797593994; bh=XqaBOx51MRxU5F9XGj7ofD4VV6VjkIeNH0DraL8seks=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SvNSQlDIRiW8nfUaJMsnvGFVL8gOZOA831UNYdNmuDy8HmmB1cA0CVHPRXxJc+0wU
	 cyo6KcFpOrZkKvBDKcqWQWljtRW4NX8v/WQQyXqyApp71YdA1BS7477Sot52ctl+rT
	 leKtAfhIL0kOjKDXjvY/EtWKd2v34x+mr8Qt9gRE=
Message-ID: <8150e95f-41bc-4456-a01b-f82a52de6ce7@arm.com>
Date: Fri, 18 Dec 2026 12:39:50 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] sched/fair: Use one EM table per performance domain
 in EAS
To: Lukasz Luba <lukasz.luba@arm.com>, rafael@kernel.org, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org
Cc: rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215150529.304774-1-lukasz.luba@arm.com>
 <20261215150529.304774-2-lukasz.luba@arm.com>
Content-Language: en-US
From: Dietmar Eggemann <dietmar.eggemann@arm.com>
In-Reply-To: <20261215150529.304774-2-lukasz.luba@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15.12.26 16:05, Lukasz Luba wrote:
> Energy Aware Scheduling (EAS) estimates the energy cost of placing a
> waking task on a CPU by comparing the energy of the performance domain
> (PD) with and without the task.
> 
> Each call to em_cpu_energy() looks up the Energy Model (EM) table
> independently. RCU keeps the table alive, but a concurrent EM update
> can replace it between the baseline and candidate estimates.
> 
> If the update lowers the cost of a performance state, the estimated
> energy with the task can fall below the baseline without the task.
> find_energy_efficient_cpu() interprets this as a change in CPU
> utilization and stops evaluating candidates.

If it doesn't the result is still questionable right, since the PD EM
changed in between obtaining base_energy and prev/cur_delta.

Otherwise I would say that returning target = prev to place task p is a
good thing when the EM changes during a p's wakeup.

> Use em_perf_state_from_pd_all() in find_energy_efficient_cpu() to

It took me some time to get for what the '_all' stands.

rcu_dereference() versus rcu_dereference_all() and former being used in
em_perf_state_from_pd().

I would prefer to use just the 2 liner in feec() since there is only one
use for it, simply because its less new code/docu/boilerplate.

 lockdep_assert(rcu_read_lock_any_held());
 em_table = rcu_dereference_all(pd->em_table)->state;

Second line was used in em_cpu_energy() already so it's just a move two
levels up + passing em_table down.


RCU keeps a em_table alive while the reader uses it; it does not prevent
the pointer from being replaced, even within one RCU read-side critical
section.

But we will still have an issue since we do this over multiple PDs (i.e.
we have multiple em_table).


Did some tests on JUNO (6 CPUs, 2 PDs) where I switch the EM every 100ms
 and have rt-app with 20 small tasks.

...
     kworker/1:1-50      [001] .....  8039.180981:
eas_placements_report: eas_placements: cpu0=609584 cpu1=1321872
cpu2=1320086 cpu3=709332 cpu4=706965 cpu5=669404 total=5337243 fail=0
cur_err=308 prev_err=230 em_mismatch=709

5.3 million EAS wakeups and <1000 em_mismatches (inter PD). Will have to
add test code to count possible intra PD mismatches ...

[...]
