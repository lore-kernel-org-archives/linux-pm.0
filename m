Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496934;
	b=qwhP8x1nNskt5GrZPKCSOUlFqRDR7v2gOCa6JsZQ3Sjdb1erpVHb6zH+DyosooTsiFlA
	 oenB10JC46SRIxWd9EudanBSc1OlqOQdPHsaM3YwNd1jKSJdsQtCC3PKI37JbZPp/RgWS
	 Hwj/NmrT2HPoVkfuKXmmnK9guAyOjhPSl3lfHMo6yypXdQFIdRaYd+tz55A5v+ixqRB/X
	 nYYa8C+tKqL8asoy8ECR31VR6InURUMy1YIC3rewV+NVf8qFR41JSYB4t6+7+o08vkgLA
	 7k9mBRb1Mh9qN7zrLQJwBBHdGNPhrPxmMl37mmvvtLAutK2Ke8seqNPjKEx9IzSJYWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496934;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dTkFgIFdAKy+0gTZUyork8ZpFKSz+HwUTUOrR90t31Q=;
	b=deew9xiO6l05aJDE+jSq0Z8GF5SqLPU3y1PDXXFUn7Ac8GOB+hWoUBMQkmBWudGBZQzB
	 qd9BjauLVXffFnsNwVpbL/3GWx19FqsIPVYqstQz/NfDRHxl4WK0PC1XHT5s6vLGjaBiX
	 EccsEeAHjRI2vh1fxT7pIoY+84YnSUlUrRMrEstpNqqJMd91VakdAtz7/3gPRMyyByf7D
	 RMYxmG79/Ql5N4EvceTFFQLoj2ingecoywEkWVAiPetRpp93B042cY9c7MC4SBw5Ssjsz
	 fvWNvSBRjp1x5/8Dt23E1GAw1HaNSUQLpctf89ZJTd+PZO8mmMthAjqKPmtG4qwLxDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BPzXKIaF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B4D8606A695;
	Thu, 17 Dec 2026 08:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4D8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BPzXKIaF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6E85D1476;
	Thu, 17 Dec 2026 00:42:05 -0800 (PST)
Received: from [10.57.21.106] (unknown [10.57.21.106])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A9D8E3F871;
	Thu, 17 Dec 2026 00:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797496928; bh=ylnR1DU2HvsGYP66jH0lw1TMnJEz4NlEdOh7KGnNd8U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BPzXKIaF3KXNFRvNkWzh4IbynkLR1N6jUpSHtN6XZLQel0uLXV7EBZt0jdRFAE61b
	 FZ3g8MQAttmUdN16nrV+ysmuX0oYj23lRsvukXLl8Ombu9atA98Ere6qGPktzhK6Zs
	 lXPjnOVBnXlGh7/Dp2F949Zx1WQtxoFHWZ8dXzT8=
Message-ID: <1b601878-ce56-4389-84cf-52cc2beacb9b@arm.com>
Date: Thu, 17 Dec 2026 08:42:03 +0000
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
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: rafael@kernel.org, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215150529.304774-1-lukasz.luba@arm.com>
 <20261215150529.304774-2-lukasz.luba@arm.com>
 <CAKfTPtBA8fnmdHQyo6Um2uWDDJ_aM95Se8O3cLGB+chuZpFHgw@mail.gmail.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <CAKfTPtBA8fnmdHQyo6Um2uWDDJ_aM95Se8O3cLGB+chuZpFHgw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 15:45, Vincent Guittot wrote:
> On Tue, 15 Dec 2026 at 16:05, Lukasz Luba <lukasz.luba@arm.com> wrote:
>>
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
> 
> Looks good to me
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> 
Thank you Vincent for the review.

I would wait for an ACK from Rafael for the patch 2/2
so this could go via tip/sched/core and we can focus
on your v4 eevdf stuff.

Regards,
Lukasz
