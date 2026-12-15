Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353045;
	b=W+tTbvBE0rR87WwpVprTcjVX8IQyBZQrWeMcH3C++GJ+GMUgFkfROIDCIRYdz0ouWCGS
	 e2vXyRYqakRDgQnYq5XDpboa/EEOJ2XLAr7thBiIeMVGCMhocsEdFqO+yRtBQcB4KBzjv
	 hPrC1rHhpZJAy2S6lLiIijkIT4c4GF6/nX+66ObNUkuXPjGHGHZ9e5XtJsfWDDHmD8uoe
	 eApFF0Bi0XJ4rtJ2Awp/MVtdHn7vV7Q606T8gkyZioRKyTaxzbvfuhgf4fXwpQXYM+LOC
	 sRR6BQUba5kKw1yxQc4ZZ/+FapoyKA3VFqaL+c+XTlf48jEFZdAJ6jsxzGWxq3CxAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353045;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+HGLo2clsUi7J90m+UZ5haUJmOuu51MVjFT2O7CIQJU=;
	b=qhWJKfb65W+lh6zGSYPMRxttu+0wWCqu81zlRx7xFe8oS+IOlOCUOLWiVL4iyFW6CkiY
	 Yl9zQaL9nU4hauqizDCJng0jV89TCAoS0POCCwtvu7QdFXF+GclxCBexlQS6t9/fPm3Ly
	 jeEvhXm9zqf72yFXhx/hb0emhPcC/l1cDR8euqUhx/N/4oEiiuEMsY9aeK90d40F3di8s
	 O5E/DJqaSSf1qNwLrSHqjnebsmLAOBBDoxBE4/I7JcpqLVHxqMPxF/xTay5KAck0rfsCK
	 mqYdRbkTuRYrsAB20XmWvjwpRwGe7xcbzdmOzT0kiciw3EbjgI41k83Emszj8pB+txQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="WYuE/aVT";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16F0F606A31D;
	Tue, 15 Dec 2026 16:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WYuE/aVT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 84F67497;
	Tue, 15 Dec 2026 08:44:01 -0800 (PST)
Received: from [10.57.22.48] (unknown [10.57.22.48])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 93B193F632;
	Tue, 15 Dec 2026 08:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353044; bh=Fu33jsmQpK7Di7t9X3HxLJ3TQ5mDXr/ErEkkbDGgyLM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WYuE/aVTdaC1jr6+On3y7vrZweeDsG/U85Hcc2ju7a/rM3e2y3dCVlXZkIK9eulhS
	 /kWMTue2IBsdf0OEcP/RDzGemxVo+9A5cR1CN475MnXHOIAlSRsPmxGU74bRWVTdJC
	 22Sw50fU0hk8ybJEmgdBFrJ3Ygv0TAGzjEIuTuIo=
Message-ID: <eb04d8a4-4b5a-4359-8a11-f154fb94f587@arm.com>
Date: Tue, 15 Dec 2026 16:43:59 +0000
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
To: Christian Loehle <christian.loehle@arm.com>
Cc: dietmar.eggemann@arm.com, rostedt@goodmis.org, juri.lelli@redhat.com,
 peterz@infradead.org, mingo@redhat.com, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, rafael@kernel.org,
 vincent.guittot@linaro.org
References: <20261215150529.304774-1-lukasz.luba@arm.com>
 <20261215150529.304774-2-lukasz.luba@arm.com>
 <3f50d8e7-5071-4dbc-82f3-87c16b000d2a@arm.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <3f50d8e7-5071-4dbc-82f3-87c16b000d2a@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/26 16:22, Christian Loehle wrote:
> On 12/15/26 15:05, Lukasz Luba wrote:
>> Energy Aware Scheduling (EAS) estimates the energy cost of placing a
>> waking task on a CPU by comparing the energy of the performance domain
>> (PD) with and without the task.
>>
>> Each call to em_cpu_energy() looks up the Energy Model (EM) table
>> independently. RCU keeps the table alive, but a concurrent EM update
>> can replace it between the baseline and candidate estimates.
>>
>> If the update lowers the cost of a performance state, the estimated
>> energy with the task can fall below the baseline without the task.
>> find_energy_efficient_cpu() interprets this as a change in CPU
>> utilization and stops evaluating candidates.
>>
>> Use em_perf_state_from_pd_all() in find_energy_efficient_cpu() to
>> look up the EM table once per PD. Pass the same table through
>> compute_energy() to em_cpu_energy() for the baseline and all candidate
>> placements in that PD. The existing RCU read-side critical section in
>> the wakeup path keeps the table valid throughout the comparison.
>>
>> Fixes: 977230d5d503 ("PM: EM: Introduce em_dev_update_perf_domain() for EM updates")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>
>> ---
>>   include/linux/energy_model.h | 43 +++++++++++++++++++++++++++++++-----
>>   kernel/sched/fair.c          | 20 +++++++++++------
>>   2 files changed, 50 insertions(+), 13 deletions(-)

[snip]

>> +
>> +		/* Get snapshot of EM table data for computing energy */
>> +		em_table = em_perf_state_from_pd_all(pd->em_pd);
> 
> Given that we still may end up comparing deltas of different EMs across pds and therefore
> the result not being reasonable, we could also just bail-out (i.e. return prev_cpu?) in
> case the EM changed within our feec() call.
> 

No, we cannot make such assumption. EMs for different PDs are not
guarantied to be updated/modified one after another. It can be that
only one EM PD is updated. Let's not over-complicate this.
