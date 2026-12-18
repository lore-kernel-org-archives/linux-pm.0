Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606202;
	b=XbiqaOJtTbh1r/IEZg1pzcem+kLfXCMIwe6q+PrZ0ALNVkL3uRwlEn8ZHc37oBhh7Slp
	 K6IIJesw5khIdt0FGyihgxRqllf7DjmoTqKsQb1zz6ro5BzWnP96LtP/DyDHHwMBB3Fs3
	 Fmnh61QlRbPWplILGkH1dFQFSO6bVlDTiSUVXUHZCAZWXMqrx+JTFH3tacV8eu6K6EpXP
	 EpLfhKzNjR7HoK0T2sm9DtbwFUedSnt1QLyPRxjLModei/lY8CQy7rsEL4MwmtTJF7UhT
	 nP/tWpLJyKaVQ74lQnhWWwd9b7N0HWB6w/2E4pCe1+Jq8FYz1HIz6CzgT/nBj1PvBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606202;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DVxRtN/Vp7K3yR9SXbXtLn2T8yPJo3miBxG8WKlLAyE=;
	b=2UHVr218spaGaprnwOQ9ZBUP6NZQVtsQIq0VhpaW8Gj6ZkquHF9C3KxOST734hRuoVwN
	 aHVI7ZA9xVXfFSyXNhY3p1Bq12ZPMm08Vy6FDoXUAoxo5aR8na+9PO19Jg3ZjOOpEYm5n
	 eGFFu5NnD2quxoTih5arPHjOBMmiq+JCMEB0BhVbXoiWbl0WF8aLfe06QFgzpICkpwU+y
	 YRaPcF1n8ZKEsfq+BLhXsr3eUb1XS5NHPUPN0U4B44wFYj9X4WFU9mPhmWjx93U7kP5tF
	 xRIISGxQRgS8dy2fj+HCqRoSIaFgfnV8/aIH/SY6c7e/bRjjWZaXF5RSGk8biadAE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dHkr7zj6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA24E606A32F;
	Fri, 18 Dec 2026 15:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA24E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dHkr7zj6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1D0541476;
	Fri, 18 Dec 2026 07:03:18 -0800 (PST)
Received: from [192.168.178.6] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5371B3F86F;
	Fri, 18 Dec 2026 07:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797606200; bh=mB5y807rb/P9Yjg66c8uL/MN+S8DrS7VXzK7iIhpW0A=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=dHkr7zj6P/BXNUgeJFKs/s+BAqT7gtT1n2W4wGl1VOL5Dlyke9qsWcaEVaTIAgIPO
	 riLlVqkY9Hd71BeldVrnxZtYiaO0+6ISWEAVedLLzaoRkXO4rpLftOg9pZLkFQoG4L
	 WwzwS6WudvuzWVE5HRJMfuA+MLU/Ycc6YtXzrCfQ=
Message-ID: <d43b1c8c-a0b5-476a-b10d-3720ceaa3c70@arm.com>
Date: Fri, 18 Dec 2026 16:03:13 +0100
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
From: Dietmar Eggemann <dietmar.eggemann@arm.com>
To: Lukasz Luba <lukasz.luba@arm.com>, rafael@kernel.org, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org
Cc: rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215150529.304774-1-lukasz.luba@arm.com>
 <20261215150529.304774-2-lukasz.luba@arm.com>
 <8150e95f-41bc-4456-a01b-f82a52de6ce7@arm.com>
Content-Language: en-US
In-Reply-To: <8150e95f-41bc-4456-a01b-f82a52de6ce7@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 18.12.26 12:39, Dietmar Eggemann wrote:
> On 15.12.26 16:05, Lukasz Luba wrote:

[...]

> But we will still have an issue since we do this over multiple PDs (i.e.
> we have multiple em_table).
> 
> 
> Did some tests on JUNO (6 CPUs, 2 PDs) where I switch the EM every 100ms
>  and have rt-app with 20 small tasks.
> 
> ...
>      kworker/1:1-50      [001] .....  8039.180981:
> eas_placements_report: eas_placements: cpu0=609584 cpu1=1321872
> cpu2=1320086 cpu3=709332 cpu4=706965 cpu5=669404 total=5337243 fail=0
> cur_err=308 prev_err=230 em_mismatch=709
> 
> 5.3 million EAS wakeups and <1000 em_mismatches (inter PD). Will have to
> add test code to count possible intra PD mismatches ...

Looks like there are more inter compared to intra PD mismatches, which
makes sense (same test setup):

kworker/3:1-94      [003] .....  1987.610460: eas_placements_report:
eas_placements: cpu0=190865 cpu1=322543 cpu2=318813 cpu3=196287
cpu4=199012 cpu5=204957 total=1432477 fail=0 cur_err=253 prev_err=161
em_mismatch_inter_pd=204 em_mismatch_intra_pd=45
