Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339092;
	b=tsso2TGCwBLTtHOVoshLady+ORI6xlCXL172HmVTfXJhvGl/24zHHsgcX1aXArbXjcKO
	 3UHD5sN4/hgyUbFvsDcCfTo0klHhghIVyVzDtN9ww8/BOTlDusjzIS8Sja+MatnEjN7hr
	 LzcIX8E5FASqj3yeFRiofobUKoduKsH0YYwftxLz/3TitY73S+K+VfEDc/ra59hTWPkPE
	 SH5JxPhBQNbDg2CyrsV236FKKhCUFcv9otklfp3zW+SR+lo8zjEGMfEL1UaW35nvZ5LUq
	 gUV4KLWEnlF6LD8V6QgT2VyKKmJO4T4ZfC3wLyUcOPIHRsozoZwWzqHLyd7zmnroCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
	b=CdSm+R5P4Zu0nFSolTFILOS1QMzkEjcQ1/Lx++PiHq+hJ+QCPi4JSD3AHGBhLUQ0+AKt
	 zqUw9xC+n+FPsK4g8kBXBhd0KFwCLod3NZo1xTqCKysAXmsIdxiDvKun5k1Fr5URBy+Sq
	 q0GRtsFbyGa/j/lKfuvrcLP0fv1uA6bv5TTaqVmphDgywSqzhXCSE9WvkD9Z4vGB52TzX
	 EtbsXRLjJ4F9dXJ4AG3RMqEBM/XWMIrEY8ltjonN3RaNUAydGj3EDvXCp1hwBPFINFRpQ
	 SPCygTXicVa2DLnuDiFgZKURrIWcAD0Yswl9CGTWncEsxrr/OSoSZhsj1Jp/dndxgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhqwmoPD;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800B3606A324
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800B3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhqwmoPD
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so382613a91.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339092; x=1797943892; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
        b=nhqwmoPDDn5a+3gWlxtjJFmna54khkRE63bR8CnrhVcvMWiUBd6b6h62sJtare4nm2
         97coAxmyn1bf9qOnPslJhCyBq+rsM71aXsCU+nt3PBXweu5mKRCMmkUANs/oo0J3wqW3
         zEvfU2t+cwvsoOBdZmJwpFSCMcKRSaq8gAby6Rao6dyrIyYraijXd9JnKb2dt1QunN4s
         TK7/MlCCULMzDMbMz3ZC8LP6OiEG2QrmP/RXPbbxJ3YZt/H2Qxh6+ZnjuqMRzbb5Hs3D
         sehUqJuRIQCPWx2di6HkS1tTSaz6ZZp4w8tSMe080bRPwgNjsWY64Qx5q9VQYi7sX7Kv
         pnWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339092; x=1797943892;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
        b=wWl7HgwNW241HkYLv2rQk19m3Q4pCj4IjID4umABvsBp8D/pfC6DF2Vg0nbOjIQVn3
         YoRfvjJZ9DJbxYTWcTCoRv9AZrgl6oezwUC3jTe3lPZVyo22hSu/Uz3gBo5VdgPJG0A/
         VrWBs+U7HnBEDMSiayEMFmSy5Pmy/rAr9/jDr8TbH3JrhMdwCF2jJp67U6/G4qEbN8uf
         Ej2INpIrwppj27uz8sh+aYj5DCBF21XSa3yMR/Mq4GlwifZW7MxygVgS3eCX5RmGO4Hz
         MTc93g87dsjLpzqdeQHWjSyKfYGNmOz9pg9UnfY2QfS95AQaM7L5VSrnoDDdEl7Ldp93
         ZDJQ==
X-Forwarded-Encrypted: i=1; AL+hErF6ykJWk22idWDwMamrSmc5TgzBJ2VNuLP5OIRhVc2/kS7jwqoKOTRfCMbemvIPPoHyTTWG/tU72Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHSfXopMtPt2KOzn5h/NPLNoAlgk6oKYNpbtUf4jrlYoNNd9H4
	5Fkvb8Qvkw5ztC5T0+4/a8VC1AbGP1pmKWYNsEQrWrlL6qLOXLOdyq9y
X-Gm-Gg: AZFdTZcKIg48/dbpB5cyoyaWrW24Qb3rK5vD3u7EBUDrXPE6wSG+lXzZHm9nmktgZLw
	RaQOOPn7DQtygLmJbEPmmzwqnDANPgz5le4SGMPiU2tgNZutR4U6iZLFNKfy40rCcFXM6IHCm90
	Bzc3fSIlGjk9ywz9rhHvJPK2ZsIR0hNOkCCQ4im8ly2Z6dOvz21WGJvbBQHMg3ZBfx+4G9h8zkW
	H7zXo6jcy6CGKF10SXbUbuEmpypHdo2MgqpoU3cDnAIYWYDCAkhK/dJIsZKSPPGYwWk1kltZ1OT
	/7+qPdRRWavioIdZaPnQyRs9p8a3Aohcw+zpVvgxM8hFLTGOoG0kWKW8RExzG2thpB7R+oYu5tf
	Z4mM8+oMqcSwFUaapqbyEF4MqHu63U2v/55nodcy02czRiiBRX0+KryXe7EqLq2o4C7kzCXq/wb
	ibg0hXb9BlfQBYTpC955K14UHQNZtEhFh6O+xrU8OEh6byfqifQWtdjEN4yLERVWLnJTJQfSZtM
	ufvjeLYlCg/J6DwgW/QNAIrjTU5u0K+aO89IdKmS3/h9kuXQ3cKD4OhUyMaw/TdsyqBu6r+MGY5
	oxOPKwv9RiLHQvcpkQYdn9y3dBuEe6Etpa5Qc5IPUuM6gWvybrST5PCgaWMsO4V0RMFTmmW02w=
	=
X-Received: by 2002:a17:90b:224c:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b93137bfa3mr2236089a91.25.1797339091734;
        Tue, 15 Dec 2026 04:51:31 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm2142220b3a.17.2026.12.15.04.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:51:31 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 20:51:21 +0800
Message-Id: <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com> <20261215103723.GA1925483@noisy.programming.kicks-ass.net>

> Strictly speaking, a single fair task will, per definition, not have
> lag. So resetting lag on a change to the only remaining task is no-op.

True for the task being re-niced, but what about other tasks sleeping on
the same CPU? They hold the previous idle_seq in vlag_seq:

  - the only runnable fair task calls setpriority() (DEQUEUE_SAVE)
  - __dequeue_task() sees rq->nr_running == 0 and bumps idle_seq
  - a task that slept before that wakes with vlag_seq != idle_seq and
    clear_entity_local_lag() clears its positive lag

I reproduced this on the v4 series in a 1-vCPU QEMU guest. Three
setpriority() calls by the only runnable task bumped idle_seq each time,
and the sleeping pr/ttyS0 task lost its lag:

  DBG idle_seq_bump cpu=0 pid=67 comm=test seq=0 flags=a
  DBG clear_local pid=28 comm=pr/ttyS0 reason=seq vlag=19612 seq=0 idle_seq=1 flags=9

I also ran the control with the idle_seq increment skipped for
DEQUEUE_SAVE; the same guest run kept the sleeping task's lag across
its wakeups:

  DBG keep_local pid=28 comm=pr/ttyS0 vlag=19612 seq=0 idle_seq=0 flags=9

This transient dequeue doesn't look like the CPU going idle that patch 3
describes, and v3 explicitly skipped DEQUEUE_SAVE here. Shouldn't
__dequeue_task() skip the idle_seq increment for DEQUEUE_SAVE, or is
dropping sleeping tasks' lag intended? I might be missing a reason this
transient empty rq should count as idle.
