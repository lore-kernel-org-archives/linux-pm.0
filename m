Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157141;
	b=WvX6atTkx+xaBtm/zuSDJ+SOBs/LfFNEXDhgPesfQZghh3OCOQvfIHRy0h0aEKDSgtBr
	 qOlk7DIHbRaYpyYKx2eNxIQvdtUNuM6Pu7W9AXlzS+PXlbV36T3q1KBUBvnoUV0hYy6v5
	 HRriy17EmQSdT56GaYC9SE/980B1M1jrl8F5bRlOScS4IafrmUQ5AKqi9gnJAbO2GqoFu
	 A6XpVdKOO3T4RmJ8lyyG84wLLXqsdg85AvsJyXuGz7SRuZhJYwcdcr0ona8uYDT7ACOOh
	 rzXaumA4f27xXzlyZW18yO/MiAHQeiZCoI8RHHBxAQe2fI8PDsZqHt5TiCOrpMwC+KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
	b=rjk1ghSgNx7l+ELl8CsPymBmeeUAk2Iw93BF9mmly1+xrdATxoaZej36jFNRHCo+CvWA
	 b22xOFFcuWSqbLBkrcGeYg5towkkDyyxOPutTs59LM8BDF4QNlmg4EYe3bGEKMVnw7leZ
	 z1ZfAq8LtFq7s2kxxdcefMSdRvA50OX9ZNAV0GkRZPE1FtVrGcnFUgLOqLemQDaYoAt+l
	 9TOhQ9SYXUNMQ6Da9A8Ay81pFt+UuS5HQzbIeROUuSKeEgui/W3ACY9Gj44Sblh+06NBZ
	 6nH2Sx28SMKCF2xHXRPtn029ZEFa5aFyckh3GvxkALR6/9+zU8r/ofAOUCC2vvWaGuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwrlQaiA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35505606A682
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35505606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwrlQaiA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc373b57c8so379325e9.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157139; x=1797761939; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
        b=hwrlQaiAp5VtvJ6zk+92YpnYt9fpLryUVclJAzP5+Rq56T0m3aV9SaBjHP8ek8loxK
         lx7jc7vRAju7eGdV0zPIsHHoAPRpW7js4BLcq6Q7xYZOtwJC5K8fnYvcYnVNPDZG/kbg
         ysyahSzYjY+eJYpY947CUENAsbIPjwN8qN4Y84EUIG3/GEeAVutiTllg4n9mmLeCIyh0
         HF2ckJI6z0g8oWJey3lvujuVupEPMnEddelQ3ky5QHcEp6f4YiAMe9UyBHjdBT948+eg
         0zteW7lPSYYR6RaVwBiofwN+RADQwYpfmoMhmnla6d7t9mQW0P+KCi7sygRIUKweR6sR
         UzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157139; x=1797761939;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVy7JkuUem7qdGn/tLwe6UXl10PoiL41bAiAQFuVsUM=;
        b=EhMOyZybqq37oPV6nMwEFEY6gY7ecHnxt17AcskGaPR004YvI1foFzDGrBXFJmUa2A
         S2yfVcgciM7l1YjPGbsrfnE28hJOqOY+iN/rK2Z0EY8wZrZRnG4/Jpm2xPlQ7miBUoLz
         DtAp89ggQW33HowQpPOAUfuuYlhAlnNE9VFzCHf31ik7cE3/ruTp3wJdZW0PBlpbqgBf
         LyaaKzeVZ/l2DWVicHpQ+ip5Gp5KhcEFyvLjeRA+ARcDUeuZF0HH3CokGdQUMqs14i3j
         jHBOksHopZrCBZYzTFSugV1RYwNUCsYfBpNb2fmkTHBwIIHsnZalJQYvCqGUSic5Gdhl
         9yww==
X-Forwarded-Encrypted: i=1; AL+hErGG0qd//q05/o9O0hwPT3CueH7Y9mGW2qFXoc7476t0Db1H1YdMQ0rVKVUYk2zUBi1TwfxT+V3hrw==@vger.kernel.org
X-Gm-Message-State: APuU4Z91twjxwegdhC15UXpow2/a8uObrYVnUrttnldMkQ86YVdIW4zp
	ABvrDywU/AhyAqd4PjpWLUtnW4EEtBKmH3dLRguCwECouI2rRSqhpVrO
X-Gm-Gg: AZFdTZfkEvdUmcI+J3YLpovCfqARH4rU1ltcLywa0hqazhaIqoGsJzMPUoMwN5FU/Hs
	fQQeUnA9zG/lzDGj9+lPHLZeTrtjMbYtjXTGMCPqP1plIFbKi96Xj8cvYjlmeA6dGf9e2Oo18UC
	3uBOkSydPteTDpQQQG6q4u9Zs+kIC3H65vAMzFLKp8hSe4g6dnET+OhBQ4OQJoLo0Jqf+7dThc6
	Shmj5XeI805wcxbnXxqIwdb7VFz2fwbJyAq0jCRm8VZ5TpP4+EOfNXLXwGA5Duq7B8EQIXuCuPp
	0rh+eVTFD7eZmEp+7XFelo6ogQtxcxX3IPRXqzn3/GakaYTeOM7wDhq2f0nfUpsJ8hz6RnEZVWQ
	LWq4NP9B5qqKDpnK8oWtOIe4I4wcWbopTR9CGgphi/KxDBa1Gw3/n6RMoiR61h0wdTpUMZvhLnB
	eNmNMMVT80PoBdJTEsOR4HHwVo5D3GYv27HYlvYmr7bwbhTSNLq7uVC7UQtmUOwnD5MZFccKW4O
	PIZpuYVj2HBgznJST3aX67SLrM8qKB/0jSK7N8DYm5gNskLTDdAdFW8vry0/AoJH+fFpm+yUOlg
	cHRboQPFVxiXZkT+YpiFi5EXGjdxHftvT6gHpw7WxprxLiCI9kBQ1JTFfcV+VbRxVVpCnKeW357
	oND8=
X-Received: by 2002:a05:600d:8641:20b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bc3a46fa13mr21844455e9.1.1797157139437;
        Sun, 13 Dec 2026 02:18:59 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm172577305e9.12.2026.12.13.02.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:18:58 -0800 (PST)
Date: Sun, 13 Dec 2026 13:18:55 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 00/20 v4] Improving latency of short slice tasks
Message-ID: <ax5vASLVp2oLRar7@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>


Hi Vincent,

On Fri, Dec 11, 2026 at 03:10:58PM +0100, Vincent Guittot wrote:
> This is another round of scheduling latency improvements which fix
> some remaining corner cases and start to fix somes cases when multi
> short slice tasks are running simultaneously on the system.
> 
> This patchset gathers 5 different parts:
> - Patch 1-2 are small cleanups
> - Patch 3-5 implement reset of positive lag
> - Patch 6-7 take into account slice when selecting CPU
> - Patch 8-12 add push callback for fair
> - Patch 13 pushes misplaced short slice tasks
> - Patch 14-15 add active push of running task
> - Patch 16 pushes misfit task alone on a CPU
> - Patch 18-19 rework feec to take into more inputs when selecting CPU
> - Patch 20 adds short slice support to EAS
> 
> More details changes are available on the Change section below
> 

[snip...]

> Changes since v3:
> - Use the current cfs linked list instead of a dedicated plist for
>   checking the tasks to be pushed.
>   I haven't ordered this list as also suggested by Peter because the
>   periodic load balance moves tasks in the list to try to not always check
>   the same tasks. This might be considered later on if needs arose.
>   I also use a max loop number to not overload sched_switch.
> - Removed the decay which was applied only on local wakeup as it was
>   creating an unfainess compared to task migrating at wakeup.
>   It might be considered later when both can be decayed.
> - Cleared not only positive but also negative lag at wakeup as a task w/ a
>   negative lag at wakeup when it prev cpu has been idle means that it has
>   been dequeued before the end of its delayed dequeue and its lag would
>   have been cleared otherwise.
> - Fixed some cases for taking into account slice in select_idle_sibling
> - Fixed support with SCHED_PROXY_EXEC

Well the crash that I reported on hackbench is gone. I ran the same commands
as on v3. I just wanted to check that first before running more tests.
The series also applied smoothly so it's really easier for me to play around.


Cheers,

Kayra
