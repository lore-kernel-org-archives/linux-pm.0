Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258641;
	b=o0EqrWiN+u1JSdWR1Tjqt7EtYxmxiNiRg7GDMiaL836itRrahREPzJzDIlLZjp6+ehQU
	 UqlC0YipUjDEenVwzhl/6OL09NQguwibBUvTwV1vEIucr+3cEUGNngXuZWJ+h49lWBLU/
	 gncxlGkEZshlmenB5h3OaIiEebs16BMltuZpkTO2BZDvAOCbe76QYAqogByiEmJqNsBl4
	 69QlIe4quuCatTLGtmXetYUrYWgwDLw9+lOHk3B3LIlGdhP11Ojcw2+MuDIV6T+MHe4iA
	 bsIWLaMWFj0EJknUZk0GKZL/ONnrTOffvG3JVz4MgQwODDs52cIlT+2kXYepamo9b+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258641;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XB31uBBc3c4v/NajtgiyCpVa2fHzJEEr56/TZGCj58U=;
	b=SMZtVvl/GV2KcCCY9tiHjqYE1JdtMlFoQTlRpYVpk1pJQPMiR7IRqzpQPBzmFilteKH8
	 gKt2gKf+FqcDGNMTmVj0/Ng7bLOyvQd+QMiTj0jsGrKFef+Lup8dxB0oj8cmvfCIN5dRu
	 NZQ0Vn75cVSFNUToOjIky5Mkfti00iN5SaPYYtE9JCuwQokgo9AGRHajY1Cl9fnHp/rop
	 3GhmqvNdVHYCiAZZDZOh8c3j/yzkIjATt3qp9CAYoiljncTdrYTKMyhshla1KDaUEdw2s
	 yaPYRFOfrSuGQA3Fek9HS/t9FootAythaAS7WjlQDFT36Iin3odGH4ufJ+0hGcWV9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=URQFK9Bo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 683B2606A329;
	Mon, 14 Dec 2026 14:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683B2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=URQFK9Bo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 632C1143D;
	Mon, 14 Dec 2026 06:30:36 -0800 (PST)
Received: from [10.57.20.196] (unknown [10.57.20.196])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2A4BD3F628;
	Mon, 14 Dec 2026 06:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797258639; bh=aX58nyW/bBhbbdu1JKVeTmd+8lcchl9hblLDeOE4UN4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=URQFK9Bo+JR9lNTEvh20vOMBIANVTx3SrQ+CQ7lYIN+PP+xPhO85Z6GzUPuqmfpG9
	 cenv9WFWcu2smhACpB+d8UeiUYM7jA2e9CMeIFJr4TBJSTWZW2qjmTvbpcoQsAXVSH
	 1H/Lxma5kRumLELX8tn62DyrBHFPxs1ulSibgkxs=
Message-ID: <7d23f67b-603c-408d-a987-68b66daa4139@arm.com>
Date: Mon, 14 Dec 2026 14:30:30 +0000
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
Subject: Re: [PATCH 17/20 v4] energy model: Add a get previous state function
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, peterz@infradead.org,
 kprateek.nayak@amd.com, sched-ext@lists.linux.dev, changwoo@igalia.com,
 bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com,
 arighi@nvidia.com, void@manifault.com, linux-pm@vger.kernel.org,
 vschneid@redhat.com, mgorman@suse.de, mingo@redhat.com,
 pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com,
 tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev,
 tj@kernel.org, linux-kernel@vger.kernel.org, rafael@kernel.org,
 juri.lelli@redhat.com
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-18-vincent.guittot@linaro.org>
 <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
 <CAKfTPtA9sASa8Cp2dBkcER9Vu+Ptt+jafuoSSLWKH0f9XW1NpQ@mail.gmail.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <CAKfTPtA9sASa8Cp2dBkcER9Vu+Ptt+jafuoSSLWKH0f9XW1NpQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/14/26 14:11, Vincent Guittot wrote:
> On Mon, 14 Dec 2026 at 13:48, Lukasz Luba <lukasz.luba@arm.com> wrote:
>>
>> Hi Vincent,
>>
>> On 12/11/26 14:11, Vincent Guittot wrote:
>>> Instead of parsing the entire EM table everytime, add a function to get the
>>> previous state.
>>>
>>> Will be used in the scheduler feec() function.
>>>
>>> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
>>> Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>

[snip]

>>> +static inline int
>>> +em_pd_get_efficient_state(struct em_perf_state *table,
>>> +                       struct em_perf_domain *pd, unsigned long max_util)
>>> +{
>>> +     return 0;
>>> +}
>>
>> That is odd, since 0 would the valid state for existing EM.
>> Why we cannot return the -EINVAL ?
> 
> Yes probably
> 
>> Do you need this in fair.c even if there is no CONFIG_ENERGY_MODEL?
> 
> find_energy_efficient_cpu() ->
> find_pd_cost()->em_pd_get_efficient_state();
> em_pd_get_previous_state()
> and find_energy_efficient_cpu() -> find_pd_cost() are always compiled
> but behind the static key sched_energy_present
> 

Thanks for the confirmation.
Yes, I have seen that code, but wasn't sure if that would
be always compiled. Let me review that code.

BTW, in general I'm supporting your idea from the patch set,
to look a bit more deeply for a better CPU candidate in EAS,
not only the one with highest spare capacity in the PD.
I will try to do experiments with the power meters.
