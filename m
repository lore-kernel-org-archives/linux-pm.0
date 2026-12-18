Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610395;
	b=Vy8hVI54z4wRsTCaHSESF41XWVc23a31mWbU4eg1eM3ueqKP12tDKGJuXcUMq71IocOs
	 KdQ1pV8uvukSYylRUq1SKlex5eIcsuiEdksHzYcqIObpoOvYVluxG8FmAViVL42RYRdp6
	 l7wb72TwFhTtnMdYz16+KJq7SjxbjoJ+sQCCrVwDBHxwxTHUUJBKlzNUvthstL7l+Dvfq
	 gWvvGnCdnrniyWu691qR4Ta3z79eJJMRGBhVl9v81j+x4wLVTNMyeLQmsu0VgJ8p1v2VD
	 916k92UE775t+fr6rTqGGIBA97fAWMKxtd0Oljya2WeKxJPT7osRp36tarJN7tlooiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610395;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2JSq02N9OzSeXevFw1HN2Op0FiYWjd1bHb4O8FHljVg=;
	b=QZEBZTx2n6SOrX6EY+9d2OKTBK5yjkFaBDatpB12Chbtu2Mh5TAEJ4jeOj59xqtYhzcC
	 A0WjKiCVnE9FBybMjJ0uyJ9qkU4LXvyCkwCynleWedDBHnJOrbHuyHgc12rqmH4CUvTen
	 KEln5Fk5PVDt3xbi0BJApp+IacId41Wrk5DgZJN2Zrq5QC0gphpICYt/XZ859p8xmrwfp
	 sdi7dNOKFz2NiGpmxzwVgaYAhTs7Y9u7rCQG9JHcBTsWPaiumGg4ovQy6TJH+QYKQuyLC
	 YClWpvBxDq7pHtvd62qgAjo00gqhx4BxETtxPuXri/qCFFYGjxNTQLHzjHYwtT6GwFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=niSJlTF9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34112606A686;
	Fri, 18 Dec 2026 16:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34112606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=niSJlTF9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 847C91476;
	Fri, 18 Dec 2026 08:13:10 -0800 (PST)
Received: from [10.57.1.203] (unknown [10.57.1.203])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A2CCD3F86F;
	Fri, 18 Dec 2026 08:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797610393; bh=HDfPIqeYIx7g8J+v4GG64gAON1KCOA8KnCORHiz5WgQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=niSJlTF9vYMsigqI+/ygktVjvY8DnL7bQCOI/MLZ0Qwoc8Ln+f8NCwa/Xi28tmzt+
	 Gpng6j0EsN9SSVYCYMdbw/o+QftRge97k7iLA/tNKi/3iZ39A/KYb/BsF9DK1w1MgU
	 yyNwZfLorO4x4AN286JJ5zZP9sjE9n+mzVAXCwPQ=
Message-ID: <7228153a-4edf-47ba-86d4-33fd71578084@arm.com>
Date: Fri, 18 Dec 2026 16:13:07 +0000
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
To: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: rostedt@goodmis.org, bsegall@google.com, vincent.guittot@linaro.org,
 juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 rafael@kernel.org, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215150529.304774-1-lukasz.luba@arm.com>
 <20261215150529.304774-2-lukasz.luba@arm.com>
 <8150e95f-41bc-4456-a01b-f82a52de6ce7@arm.com>
 <d43b1c8c-a0b5-476a-b10d-3720ceaa3c70@arm.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <d43b1c8c-a0b5-476a-b10d-3720ceaa3c70@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/18/26 15:03, Dietmar Eggemann wrote:
> On 18.12.26 12:39, Dietmar Eggemann wrote:
>> On 15.12.26 16:05, Lukasz Luba wrote:
> 
> [...]
> 
>> But we will still have an issue since we do this over multiple PDs (i.e.
>> we have multiple em_table).
>>
>>
>> Did some tests on JUNO (6 CPUs, 2 PDs) where I switch the EM every 100ms
>>   and have rt-app with 20 small tasks.
>>
>> ...
>>       kworker/1:1-50      [001] .....  8039.180981:
>> eas_placements_report: eas_placements: cpu0=609584 cpu1=1321872
>> cpu2=1320086 cpu3=709332 cpu4=706965 cpu5=669404 total=5337243 fail=0
>> cur_err=308 prev_err=230 em_mismatch=709
>>
>> 5.3 million EAS wakeups and <1000 em_mismatches (inter PD). Will have to
>> add test code to count possible intra PD mismatches ...
> 
> Looks like there are more inter compared to intra PD mismatches, which
> makes sense (same test setup):
> 
> kworker/3:1-94      [003] .....  1987.610460: eas_placements_report:
> eas_placements: cpu0=190865 cpu1=322543 cpu2=318813 cpu3=196287
> cpu4=199012 cpu5=204957 total=1432477 fail=0 cur_err=253 prev_err=161
> em_mismatch_inter_pd=204 em_mismatch_intra_pd=45

Thanks for the stats, occurrences are visible.

Indeed, I would expect more inter-PD mismatches, with longer
time window between accessing the EM tables of different PDs.

However, I think we should distinguish between these two cases.

1. The intra-PD case (withing PD).
We calculate the energy delta by subtracting the estimated energy of
the PD without the waking task from the estimated energy of the same PD
with the task.
Using different EM tables for these two calculations can introduce an
error in the energy delta.

This is something we can easily avoid by dereferencing the EM table
once per PD and reusing it for all the energy calculations in
that PD, and without adding any additional synchronization.

The solution follows the recommendation
in [1], where a local variable is preferred over multiple calls
to rcu_dereference() within the same RCU read-side critical
section. As stated there:

   "Repeated rcu_dereference() calls look ugly, do not guarantee
    that the same pointer will be returned if an update happened
    while in the critical section"

2. The inter-PD case (between PDs).
The things are a bit more complicated...
The EM framework allows each PD to be updated independently. There is no
concept of a common EM table generation/maintenance/updates across
multiple PDs. That's the sane approach, which I made back then.

Furthermore, extending the scope of the RCU read-side critical section
won't solve this - RCU allows concurrent updates of the EM tables.
Even if we got all the EM table pointers at the beginning
of feec()(), we might still observe an intermediate state while
many PDs are updated in the background.

3. Bonus about EAS.
EAS already operates on a snapshot of CPU utilization and
other scheduler statistics, which might change while the simulation is
running. We can also have multiple CPUs running EAS simulations
at the same time and selecting the same target CPU, which
might no longer be the best CPU candidate by the time
the tasks enqueue there...

4. Bonus about RCU.
Extending the RCU read-side critical section wouldn't solve the
inter-PD consistency problem either. As described in [1], even a
sequence of updates performed under a lock does not appear atomic
to RCU readers.

The solution follows the recommendation in [2], where a local variable
is preferred over multiple calls to rcu_dereference() within the same
RCU read-side critical section. As stated there:

   "Repeated rcu_dereference() calls look ugly, do not guarantee
    that the same pointer will be returned if an update happened
    while in the critical section"

The same applies to rcu_dereference_all(), since both macros
ultimately use __rcu_dereference_check()

5. Summary
IMHO, ensuring consistency of the EM data across all PDs would
require additional synchronization and changes in many places.
Some mobile SoCs have 5 PDs. I am not sure if the additional complexity
and overhead in the wakeup path could be justified in real-world
OS & workloads. Furthermore, no one guaranties that always more
that one EM would be be updated. Your test is modifying 2 EMs
always I assume - which is OK as a test case, but might not be
realistic in real silicon SoC where most likely Big CPU cluster
is affected by temperature and thus different static power.

I would prefer to keep this fix focused on the intra-PD consistency
issue. It's self-contained and can be addressed at no re-design
additional costs.

Regards,
Lukasz

[1] Documentation/RCU/checklist.rst, section 3(c)
[2] Documentation/RCU/whatisRCU.rst, rcu_dereference()
     https://docs.kernel.org/RCU/whatisRCU.html#rcu-dereference


