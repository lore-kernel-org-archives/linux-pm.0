Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440181;
	b=GNAZkjExouepOfOeH/ulc7oyeTf7tSFZWlS5ESwN4bA99+pNs9dynvn+yFLn3WbZ9JRW
	 dML3ItIday6dXZtfiBWL8TjU0UXDLyRmdTs5h4h9PGT8A8GQ73mDbuvuhAObnCRQ93WAQ
	 ADNb39QWn/cDXX6TQo8dzuejdcHI8VduxzHe5uUHt53n8Mg1FclAUfLI6Fvztk8dqYbkR
	 ThDV0C2OgsDQyGUseBEmbmKNxQtqizubEdM/5aupvYTd+XR21YhEsy2KqQp5o8gaJkZSX
	 cbM8meqKGfSZ6BJHfv2R9tiiQKIwaYk1t3CrK8BsCRhqX1Qr1m8zxLoaC910Y8kUfWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440181;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
	b=uGzS5AYAK40BTlAN8UvDGmaCTwK2dYfvOidsF6IoRqYBq933f5cMsp8y1e80k3VN6KTH
	 9BIapc2aksO35EdnuH5dnTmWFNAY+/7rV5B2KFPXIPI5LZ9C26MU6wM4OiAxXlk0voB51
	 TRJCb/cjaRrptf5BsD9bU4I8wb6Eh/3l2LY+1o6GfV4VPDWMlyLMVODqTOq1INlT+LEw4
	 0LX8oB4oZ2a8X7QgkuUTcwwvu+CGzPFWP3dYowdUUQKHVCvXEiyjaxeqnTplGKFQwhpYz
	 l/K2kezXabqxNv/Mpc5YHYN3jwPVp/EMLiqTHPz+UNv69SwhcPOz1GT6EtMSx0U3tBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PquWaUXA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOf80uw1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA09606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PquWaUXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOf80uw1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pU4Z1583628
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=xWHRpqVChOYVvDG9qV6enBkJ
	3tNEOkddcBCedxEciQM=; b=PquWaUXADT4sLNhOckk3+ahjjAk94Rx1pRGusjtE
	u4GZ1V34jTcJeoQESL4hoAU+uifpv9ME0YUecUOdR3UfsrOOyZ+zSxAm1KpuhR0S
	C8GVxAXh+BDlVEWYP17cMc+pXzkkMEDql+PStGBT4wEGbxpNdpNulf+JbKzXZRPi
	HkK2tkxZ3YeYcQwe2Z00VtgzY2q5vxnYeOfUokY1h3iEdz0NiXhalmqtFbAfqvC0
	jqklmy8o4kPmmTJoaNsPp6mVdXdeMUcgjsRB1h54l5DYndmGIovEnas5o4xk0FmX
	muFs06WVd00AEyP+Sh3O/gUdehWf1ZcMarpWyqViTPMVtA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7m7qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:42:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7779e3249so48300295ad.1
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 22:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798440178; x=1799044978; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
        b=cOf80uw1+hIXI7Y4vHYrVEMad8swpWC5w/xU9bvBD3rvgWKh7gRPk/7n8GtYbta+7/
         9Z3mYeKy78zc1WVg9zlWfz9HDMezLl9Ex4EI9D6F86nOTf6ZOjHd+UXfR9Z/EjDo9TvM
         hhYms7bkNjIST9iTH3B2FRfGIm6rnlFHYQ/B+3IbNfT74i8ZjV8syddms9oqoLnAlDeO
         0eolScQuo2UeznAgqqXUzeFkv9pW2wGxS9U4NNAGgIzCmZ9m5nfVtqrgqBSIgERetzBW
         iuWt6jt/oK49sTVU3Rke2botaxMMSi7UjAWaGa3iGGN6Az+JCQVjTolnAkM3QrwRi3Ji
         T2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440178; x=1799044978;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
        b=VX119+OkVbDVHtM4YQ9E8vQ2Z9tF4e90sb/bwVVcG9wGk7+keJmGuFW79YitBtPvOD
         NFx8/6kGEltA+VzYnVSaQfvsFfj7mYzGzZElol1fwgTkLhi13gzUAvRH2id6W1eCl9xB
         MtgxyC6p1n05JZOtAbtjt/3ydfTHeQL3OOFCuWBIYLR5ZvghaVZW34Xz2opYZ65p/rkf
         qPV4vJ68xszOk7E8rJJm91/6gPvgqfrZQjbeINursQWhhIWT7iCfrizbGYLHP58K6/kT
         JN1aUdvTAwvpqjtszeCkVEJazMQr3xBrjP0IQxZ5FfZnpx9cbKQZ10SZ1VwYyOLA/9UA
         e4tQ==
X-Forwarded-Encrypted: i=1; AL+hErFCsSDv77iq8WCcwHSdr86t7arphqdFIJD4NF1NuC5BHqC1rairEIWXqItdwa9XPky6Pu+Os5N9nA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHa64nx/c9hOcql60DcFFECkoKhC2/cOyVPbd1fGJrfm1TC/CyS
	mCzkpPVjKqR5xpFFMbHruLJT/PbPxYWrG4rBr1vzCZtbSK2ZIDMGUNTBc59FE5uRNdSUCcCCwUq
	XPg/6ETD4jr8W3P5LTn2ZeuVdrzy4TFp3iZck9aFxfpR0Ul9C2RPsRMOW0Nhebg==
X-Gm-Gg: AZFdTZeJwbP8sgohXFpJOlvYqzElDx7eoSAOb01D1/feVSci/83dA0EfWLeEisxmuF1
	WtDIoBFnVgXCFdWq+k29NpUnfzU+M1Gr1N4ZZldpcqvJjuhQ73ps8rQPGAYD2ykPASaCQpvXWHR
	QlEKTzuFyfpF7wAR7OYhpN3SGF+GZwOPkkykK7T/dOvMz/Zu6zvoBPU9oEjqp8I7PVRZHF7P0zg
	wvXwcx3TQR4pWv0d0w5EjzH8z0N1/1H4Ccso+dWbzEVgPwwymD+5K8OZ8D3UvujbStQHsBUTMyG
	ECw9r3gHCyD1/tSm7zedMVFd+pLtAp2H5KJMB2u0zC/Sv/Ns/uyZOloiLQ5oONulY9kpHUioH19
	yYJhS4DG4Dc8fptBjO0tgZ61R16KNMD636v4VYdiB4FRsSpXZ5/EHTZ78nWpXvLL5AuMLPurpyk
	lY39iJvEeAb4hS2hSkOTg67yndmALLDhQBV7DR54roXJBeixZcwEdwllxh2YRJFPNhdNJiJvaYO
	A==
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr139003195ad.16.1798440178103;
        Sun, 27 Dec 2026 22:42:58 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr139003035ad.16.1798440177610;
        Sun, 27 Dec 2026 22:42:57 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm140926595ad.20.2026.12.27.22.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:42:57 -0800 (PST)
Date: Mon, 28 Dec 2026 12:12:50 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Christian Loehle <christian.loehle@arm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
Message-ID: <azIE6jf65uFXO923@hu-anancv-blr.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
 <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
 <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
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
In-Reply-To: <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
X-Proofpoint-GUID: YXRpbnK0fgtBI5G1UFe4vcrfgQIMFoGP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX7ds/5hlZATtQ
 26Y20XQhEfLDPch1i2J2prkXSUjxS+KAo/91sQ5a9CJ7l0XgWys5gdS40phqXp0aNyCjzISfEj1
 Q3xFxp4E686JoB8kZHx2qE4qwdr1lO0Ej1QAyE6QGTQBF0TkofI1SVu4YePF0EhFCM6RrY+NIV7
 ySTNzEZabKpc6TP+EumwkYhBIQ7r3V9or1f6p/YKRSSzRpCuUrl0hCUb18QL/Fm6QS//0hEL0Ke
 0c2bkTP5h+vS738nOXjUEpG6tCIflCWm2ZuD/bNyYr2OuJpb5Uvsqm+RYkRlJx6c4/Oy6AIN5oW
 VIXWGQDFleih5jZAQgEp/z2FNmiM5C2xTr22P45Bc8SjSpnGD0FWxFQwAXp9ghh3ANzXQF76e+3
 sIgAml0dkWeYy1Wct957VevJANsNlSF12s8LP96ca8QZkNWmJlNeGG3fwzdtyuhSrNjbLIozxk7
 ZNwFzybSBn1IqvUaPIg==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b3204f3 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=Uj37M8ybHeN1t948rDIA:9
 a=CjuIK1q_8ugA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: YXRpbnK0fgtBI5G1UFe4vcrfgQIMFoGP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX02bFbOHKs35X
 +fT45XPOVDOtfo3KDjkZ6ECsw9BpvQlvVD/OpRVlHU88QC4ds44oS7HBA+oUoTaSSoJHMBwEwo8
 iH57ENK1NCWQmxLKTAezbcpTB7DQ5nc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280025

Hi Zhongqiu and Christian,

On Sat, Dec 26, 2026 at 09:58:45PM +0800, Zhongqiu Han wrote:
> On 12/24/2026 8:23 PM, Christian Loehle wrote:
> > On 12/24/26 09:03, Ananthu C V wrote:
> > > On DT systems, CPU capacities are normalized again once all cpufreq
> > > policies have supplied their frequency references. Policies initialized
> > > before this final normalization have already computed their cpufreq
> > > pressure using the previous CPU capacities. Normalizing the capacities
> > > does not refresh that pressure, so the scheduler can continue to see a
> > > capacity reduction calculated with stale values until policy limits are
> > > updated.
> > > 
> > > This matters when a policy's maximum frequency is below its frequency
> > > reference, for example when the reference includes boost frequencies but
> > > boost is disabled. The resulting nonzero pressure depends on the CPU
> > > capacity and must be recomputed after normalization.
> > > 
> > > Update cpufreq pressure for all active CPUs after CPU capacity
> > > normalization so that it reflects the final normalized capacities.
> > > 
> > > Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> > > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> > > ---
> > >   drivers/base/arch_topology.c |  7 +++++++
> > >   drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
> > >   include/linux/cpufreq.h      |  1 +
> > >   3 files changed, 32 insertions(+)
> > > 
> > > diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
> > > index dd5bd1b73c43..d88f00943ebd 100644
> > > --- a/drivers/base/arch_topology.c
> > > +++ b/drivers/base/arch_topology.c
> > > @@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
> > >   	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
> > >   					 CPUFREQ_POLICY_NOTIFIER);
> > >   	free_cpumask_var(cpus_to_visit);
> > > +
> > > +	/*
> > > +	 * The cpufreq pressure of all policies but the last one has been
> > > +	 * computed before topology_normalize_cpu_scale(), so update it now
> > > +	 * that cpu_scale is final.
> > > +	 */
> > > +	cpufreq_refresh_pressure_all();
> > >   }
> > >   #else
> > > diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> > > index 994888e16708..fd565b7b8fef 100644
> > > --- a/drivers/cpufreq/cpufreq.c
> > > +++ b/drivers/cpufreq/cpufreq.c
> > > @@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
> > >   		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
> > >   }
> > > +/**
> > > + * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
> > > + *
> > > + * To be called when arch_scale_cpu_capacity() has changed while the limits of
> > > + * the policies have not.
> > > + */
> > > +void cpufreq_refresh_pressure_all(void)
> > > +{
> > > +	unsigned int cpu;
> > > +
> > > +	for_each_possible_cpu(cpu) {
> > > +		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
> > > +			cpufreq_cpu_get(cpu);
> > > +
> > > +		if (!policy)
> > > +			continue;
> > > +
> > > +		guard(cpufreq_policy_write)(policy);
> > > +
> > > +		if (!policy_is_inactive(policy))
> > > +			cpufreq_update_pressure(policy);
> > 
> > Nit:
> > Doing this more than once for the same policy is redundant, right?
> 
> Hi Ananthu,
> 
> This refreshes a shared policy once per CPU. The "cpu != policy->cpu"
> skip I suggested in the v3 sketch [1] avoids that. Could you consider
> it?
> 
> Also, it might be worth holding cpus_read_lock() around the loop, like
> cpufreq_boost_trigger_state() does. Otherwise it seems hotplug could
> move policy->cpu behind the loop and that policy would be missed.
> 
> [1] https://lore.kernel.org/all/fbd7fe35-5e14-4589-a072-909e49a92e76@oss.qualcomm.com/

I will add something along the lines of that (or that ;p). Thanks for
the reviews and suggestions :)

> > > +	}
> > > +}
> > > +
> > >   /**
> > >    * cpufreq_set_policy - Modify cpufreq policy parameters.
> > >    * @policy: Policy object to modify.
> > > diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> > > index 67629bcab646..62b446daaa3d 100644
> > > --- a/include/linux/cpufreq.h
> > > +++ b/include/linux/cpufreq.h
> > > @@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
> > >   void refresh_frequency_limits(struct cpufreq_policy *policy);
> > >   void cpufreq_update_policy(unsigned int cpu);
> > >   void cpufreq_update_limits(unsigned int cpu);
> > > +void cpufreq_refresh_pressure_all(void);
> > >   bool have_governor_per_policy(void);
> > >   bool cpufreq_supports_freq_invariance(void);
> > >   struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);
> > > 
> > 
> > Reviewed-by: Christian Loehle <christian.loehle@arm.com>

I suppose I won't be picking this one up, since there will be (some) changes.
But thanks nonetheless, Christian :)

> -- 
> Thx and BRs,
> Zhongqiu Han


Best,
Ananthu
