Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340874;
	b=vTsSxVNKoCRPNsB19xFE8PzqdquGJbL95hUvcBgtFFScFYp2Kztcgb576BF8fMoWQdlE
	 SAHDi1WlIn340vN4TVRWKrIVB23X0ifJM8nxqPhVqZ6xUB+B6TL4TOExNvpNC6L/ib5we
	 r1BGTP5KsI3LDHOzdOd6YfHInLTbdj3w53Q3m6eQ8jrG+cmrZJW3fUFUxsv5Kfa6UVHEY
	 17yr6UX4a0/8Yzq5df8SqePfl2sRf5ZWsQ+DzvUJEIaX129p+M4obPayWK1MKTg+x9h0r
	 g5KC8hEM8odSMQGmfFEPXnEVN7WuaEtxSupcjEb1ePkAU8G3Db1SYe6Eo6SFySDUAUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
	b=tqEVPEydzGOCM2oublj2LhHQ+8V0ctKQvJU/WBRqe+BtHvhG67t1HoftUc4EGdcf0jQI
	 bFYpSpWdGZo+a1f4fFfUschcJIqcecds/miwWaH+6d7NntM1UORrhD03bY8TFKwWrGndg
	 urgg1xQ54778+EWn+rpaS+dWqxBX6Lx0tdYHOe+v4A/Uc2jd+2FhYCGc9XosHQJnqohcH
	 k0BiF29rynBg64uIAOZKZQX9FROMLMBBaOjhfO4MHiAdMmb/i1ODKBNOpLbX7nIZJMWrj
	 frQWCoB+LrjPehvnYMZ2g5W205TNkENEMy1sN42bzXedJ3eRZ51F+PefDRTq9n94zmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d8aMAC6+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052B2606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d8aMAC6+
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so758226a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:21:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340872; cv=none;
        d=google.com; s=arc-20260327;
        b=ClBjkQTd/3my/RoEJVp6mWg3dNS1oPho8uXjAEllC/HtZAPHMwtcuHrGbprzqKTqXk
         NHiv9t6D5DBIXZ6sjF5HYfyPhsYgy8To4hCyFvUVX3UN7el8WI6xvBdnCuX0vxGnCf5W
         0LsGvckf/p2RXKdeUg8XrR6tG+hi10PCXT7ldTXDrOrbPa+bWdByQaUHfe3SQstUJhKh
         yZccoC1TLLQOMCvMW7c3UdzuHMrqGe/hPmXHDe2NU7IgKjsezZgSWrAxXO5qEzO8PuBJ
         0UxJpx42JkR/L7cMSQktYmlqyzDOXB5b9J7b6Opj3TziMdlD62ZqxfGKgA7gDCSsSAzR
         9T0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        fh=k0L6RgFfwNiwqy2zx9Qi150xmPfiyRHdfjuOrWlxmBA=;
        b=B+13Skz4D8dQFkHq+yxhLY3m1zv681S5WdGekqkoiuQ9D9+uD6OLFlbhZxrVLyeGlz
         FPhfJtKCcZ9Kezfi4NfHp3J1jYBRR71VKzmMS0NQTx1LgZEfZyR8S51b11D4B30gtPi0
         M4xoORlZePAQMwXc3PZ0H/eaq5T3P7lepPLu/TsfLVE7KIXq8XFGUyX0f+In4yPxor1J
         5lJIvWy8cCGM6apWjv2LEDauYwHbTfPXi0jss/F+MmGJrBz1Qp6cxEfwnF4g9sCSZHlu
         c2+HvxeRekO7QS0Qdp1swhAY/0py248z7Vf93BHnn415rTIIZXRYlxTOiqqHvaDlO7gz
         kFTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340872; x=1797945672; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        b=d8aMAC6+L6CZ2ndtzVo8LrC5EMv2DstJYHUO2JuA0ekluGYyCVhWu+dGS6eZFlinwp
         R7ayGsR5z3QZ3wwsYhMb6mSOnoa6f3hnjnFckLUULW5OrYcXrjwAYlmIBGb16UH/3BVh
         tQiXjRdwlPlA8lTm+RHNlYhXY01mdL1/L2xIoFMKQ2GCAMjnSKqZC5hPvcBo5Z+5bmBl
         n0tvBHVETZZKCz4CodVtXcTDEmAenrqwt/sX6+VH/ARHMhWABR73A+w+50G8xIv2QMKj
         Ip0ZWs2LIDs6edo4QtaZrL02FgFhoZIGsUp5UMR/b8j9gWtjI09TBcTt3a/s7lsm7zwP
         oQOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340872; x=1797945672;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        b=21VsrlCbSSn6Zs+/lo3T3f+dtqKjT0oumbsgN1VZCv2pRtIa7BhIpimE627PB6qj1p
         ba6CKcFUL4NrEO3ijAxakkJSxvSvuFsO9PmHa9B0LCIMc3AFcda0PG2IvBUpNuIfZIgS
         SOupDh7PtVqVDzUQCuRebB8sNLOUQT1MTA0AiRrZMP5K7ZW79vw29XLE6oRWNufJPHMG
         4eHZUpPP3vHfESnLgqmKJ6zMwBt6qN5zwkqu16MgNeQH+hlWfzrPR2iqayrkOhRL33lR
         e5+ckzzSg5MIUxx7Eo4BOnRCc2modV+AjRHbp/gpADKxSlfZQxybHsE1UNKyFVN14C4V
         H27w==
X-Forwarded-Encrypted: i=1; AL+hErH5dVLSipymzvolWcpMmMveqnXyoWQzCP12XDhSm9THMH9irjnKEwawcLbEuQl0mfOMAsKR+Sr6/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlT5+HBIsFmFR5LALD0cl1KrDsAqKqraj8a1AekXH1mR/DB2dc
	BWZLi0q+wNwg5exLoa49+pNEoBB3XNYbt8/qAyC6SobFgMqgZv1vPsNYUUSDp4LuIuLQ688r5EX
	xY35//KcpKKbZIQ5NYVcBxeZFi1jaFjtNGhwIqFzJjQ==
X-Gm-Gg: AZFdTZdfr3pEVbAqtNXXogp+dYIUz3j6pfQJMBucVyTR/MM1Ex8TGp70pj6tZZVvw1/
	iuuFBOVVvQJwuOwCBQ2bEBLn2U7T7kMa8EGG4ERdn/MwIU+/bYH6qM/vTxJXPO7867sf4L9z7t2
	wnFu+mQXxft6VRjbYwdSzb2BqeEJPz+4CPBsENhW8MNc62oBhWk3Jsa0PCjVeele5mmP3SW/vWN
	n6VPAXK7l5CNlE0n2Bn2UWRryncBRyjzo31F8z/JJ8kDXGSy5enwSkySf+5jN4zZ327PEuTMSR4
	+daLdRHA+YtbpQg9kjS1NI6dYWjemBHjbjfMlqGcbEmAtD4RMXi9w8RGGKaSeBMIAuaAjJ2U8Q+
	ybTLaNUOKo7t8qRx8F/YWqE8k5zOK4qlZ0DAKv2DkzgEjVB3UcZSN1qzKYmNv0RztvQTPqwClKi
	dud6XUdBk+MEmIRQ==
X-Received: by 2002:a05:6402:c4d1:20b0:6bd:2ed4:d0fd with SMTP id
 4fb4d7f45d1cf-6c7fa4b8d76mr1051832a12.26.1797340872190; Tue, 15 Dec 2026
 05:21:12 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-15-vincent.guittot@linaro.org> <20261215112830.GH1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112830.GH1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:20:59 +0100
X-Gm-Features: Aa3M54p2VHsKMtyu_Q9jgZwXfnq0GqFn2wVtxUJ3eYq7OkwyL-EU9MRZZ0e6JNU
Message-ID: <CAKfTPtDC36_di-dOsiK20KcRJG4cp=oCXkZVx+fWq9+Z1byFJg@mail.gmail.com>
Subject: Re: [PATCH 14/20 v4] sched/core: Add rq flag to tick parameters
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:28, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:12PM +0100, Vincent Guittot wrote:
> > In order to force migration in tick, we need to unlock the rq
> >
>
> This is a bit sparse :-) Why do we want to go do this?

When a task is alone on a CPU and misplaced, like a misfit task, it
will never get a chance to be pushed during the scheduler callback.
Instead of waiting for a periodic load balance, we push the task
immediately. The other advantage for EAS case is that you don't set
overutlized that disable the EAS mode
