Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069872;
	b=f43uW6bewRQlanv8bHANhUNnppkum6dV2xgIZHuAln9IBPYgb1kEN/03L0tLdfmMJUpX
	 iI1H6Ts/suEwPjquz0YGSiNWVAGqDfGClDrGhUxOCHQFUCfmASydVkGQJ4WDZZEhEPvDU
	 /sCcrDPBsg+G9RlB7EvAMd+k2Qr4Cwwn6XuvgdtTrvB/YqEzoglIc7G+1ELYPa6ZZcy1c
	 xJoTmS+ML4//Pi9/WdnBcY2yKqimuO0KNY9L0s/VteHZQ5h2oayBtfUdgTVs/s6B4a8wv
	 1zRW10dLT0DHjJlSk1IW0T/OJJBeCeDPshyLZXeoX5O5TcdWrn39z1+ddb8l1Sjtsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
	b=gMH5LlGrJzTuTLquqB4SI8wlp6EWCebwgGbLh/F3tzZwCxFR8e6AtY3VE6hHeew+70cd
	 e3gkGyrvXYGfLVrQOa3ROJZqLg8efzbObOxwNlINK5UFWahPUjGVtB5GLl4cxPwlLcqll
	 PrXk68GLlBnMWuXyepKF+wdUuaAoMotK5Sruu4d5xi69KRr4mNEl+UwzETiHARCtLD1qC
	 8iostac8URKETNy2Bm1rluUnzf6jIcEwgZkpHK7oq6lRxQvKsfKziO6JpagQTomXhM572
	 ZV8fJK2dPojT8+2n+DxkVUnxv8XHa1A49MawtnEgTrU5kh4LTjXyu9bHA4LK0qV1msg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RgwTpwMR;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F53606A31A
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RgwTpwMR
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f07a960666so16546105ad.1
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 02:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069871; x=1797674671; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
        b=RgwTpwMRcM9jsR96uXcCkK/URuVARFqfRp0aZNOQVGk1rexrwaDtRAgx+eB2j13c3T
         oSdvqlar8HEh3c/BHSC5uK4TNZ6Wxs5Eb5hgSLmgU6J6qmymHHJ1aJYbi4vXLFUctVL0
         dngU9kactxSrY9Lczi3OVwYWpaUderJexAT7FCxQphIEICd0EXQxCkuJ0RctfiOpBEs0
         YNNjRbDg0VQ1N/DH+Vh9GaQJSqVerLYYagk+8uV+nyXw+psOF5UMyRiz7r0ffFUSU3j1
         LhKCdM0UFdz8/ng3YAUesrQ1b2fRmfot+xyHB4S6GKve19q9+AlKCq+ieuNTcEXj49k1
         mEGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069871; x=1797674671;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
        b=nKTz8Gi0e3OakNodzpDEFhEM+JhI4pyFBC3ZG0M4FZEhH9SfDkPp261evBtVXuiroC
         m8ytu4XZRHc8TmBfg1K3z6avMuB9fDQJ46fXqyhNiX3AOOJjMOKHa7YOrOa/NOBcsrYu
         xxt+zCBrVjq3MM6CfKcoteQJ9OLWHBHj+TQ8F5KiOSHr5Pa6IHgt4pFApV3chk93QDkU
         8ouI9EYa1K8EvVvTbMTdwDzAPbMePgFsSiYpMmUc0nU+TyNg92uXms91kEyGCQkyu1IY
         aB8K3CcTbRax94d6uQkLJMcGOTxn7IzM+TvPHUkFcZY9zCLQFiMSXL9KDDz8b0yY+Vz3
         Bf8A==
X-Forwarded-Encrypted: i=1; AL+hErGH6dVEKKBxcLitFp55lWaZyMzRPH7ltiJaoMK5H7VkbfyVU4QsRwin2KXJz2mflLkFX4SDwlmgRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEIYihr74+4r+wFMmtkVowBN30uaQOMwssGKWSJoQpcTfUBztT
	IivqYWopCIsBzdq1rXwOwDby+MSnfEgSaATwY9/Di8oo7DSqcrzopHpZ
X-Gm-Gg: AZFdTZeZd18tk7eIyDRZM1U2ScM436mPc0Wr+8OOrEpWiNpq1taq4e8WUZgQUiVe8PW
	jmpR6i5iJsISdW2j/Up8o4j4+yFqUiaclTsu8teM56NkPOSOnGf+rPMYTKBsbj6pVV2y+k9rVlo
	Z7a9QkCEX0iHczdfqqs79pUYyAfcTyQKAbP16I9zJa7fcsyH+Eh4oY4dygevLTbAYt5f82K6Hcr
	kfuJpTFwpvWka934+IPVpLb5VjSnDFh+rM9d7QkDXsXn3Lvu+ZEreHOPTtwdxCl8VC9yGrJkhaj
	MCzaA0qrjkZC3338qsz0J7IX8ygWtv++iwizLDqYFQ0mKMHgHFrTCV0hybfwWZJseqL5PreWBZ3
	Chyu2yyywBeYN5O3ADkNp5HRG0QHcEsv3DEFq4Z8C+Em3gI5yMEm22sg2Ey9/ACZ9/8lubrM9cD
	Hv6l/sPy8xLs3tFTTLfUZm3VHod8I+idWTXw1Q80L5W8YcWSDeicyxa1RuoBsLcbXTlEdBVbjvA
	MH4mJcNAQPNxXFw+CpkGzMitW99GfApDvTocDqa1agvqY7vv1siB8LV7ahC2yFZQE9Hq9gl/fDx
	pdqH7ldeft4qq9VCq/hlkzGEgX7mSa+w+DaUJS9OHXT/cq5sFIdB
X-Received: by 2002:a17:902:ec84:b0:2ef:f46a:e223 with SMTP id d9443c01a7336-2f4a92b6301mr4148055ad.34.1797069871084;
        Sat, 12 Dec 2026 02:04:31 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61598sm117185ad.6.2026.12.12.02.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:30 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: vincent.guittot@linaro.org
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
Date: Sat, 12 Dec 2026 18:04:21 +0800
Message-Id: <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261211141119.1442608-13-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-13-vincent.guittot@linaro.org>

PiAgCW5ld19jcHUgPSBzZWxlY3RfdGFza19ycV9mYWlyKG5leHRfdGFzaywgcHJldl9jcHUsIDAp
Owo+Cj4gIAkvKiBUYXNrIGRvZXNuJ3QgbmVlZCB0byBtaWdyYXRlICovCj4gIAlpZiAobmV3X2Nw
dSA9PSBwcmV2X2NwdSkKPiAgCQlnb3RvIG5vX3B1c2g7Cj4KPiAgCW5ld19ycSA9IGNwdV9ycShu
ZXdfY3B1KTsKPgo+ICAJZGVhY3RpdmF0ZV90YXNrKHJxLCBuZXh0X3Rhc2ssIDApOwo+ICAJc2V0
X3Rhc2tfY3B1KG5leHRfdGFzaywgbmV3X2NwdSk7Cj4gIAlyYXdfc3Bpbl9ycV91bmxvY2socnEp
Owo+IC4uLgo+ICAJcnFfbG9jayhuZXdfcnEsICZyZik7Cj4gIAlXQVJOX09OX09OQ0UodGFza19j
cHUobmV4dF90YXNrKSAhPSBuZXdfY3B1KTsKCnAtPnBpX2xvY2sga2VlcHMgdGhlIGFmZmluaXR5
IG1hc2sgc3RhYmxlIGFjcm9zcyB0aGlzIHdpbmRvdywgYnV0IGl0CmRvZXMgbm90IGNvdmVyIGNw
dV9hY3RpdmUuIEhvdHBsdWcgY2FuIGNsZWFyIGNwdV9hY3RpdmUgYWZ0ZXIKc2VsZWN0X3Rhc2tf
cnFfZmFpcigpIHBpY2tlZCB0aGUgQ1BVLCBhbmQgc2V0X3Rhc2tfY3B1KCkgb25seSB3YXJucyBv
bgohY3B1X29ubGluZSwgc28gX19zZXRfdGFza19jcHUoKSBjb21taXRzIGl0IGFuZCB0aGUgdGFz
ayBpcyBhY3RpdmF0ZWQKb24gYW4gcnEgdGhhdCBzY2hlZF9jcHVfZGVhY3RpdmF0ZSgpIGhhcyBh
bHJlYWR5IGRyYWluZWQgYW5kCmJhbGFuY2VfcHVzaCdlZC4KCkNoZWNrIGNwdV9hY3RpdmUgYmVm
b3JlIGNvbW1pdHRpbmc6CgoJaWYgKHVubGlrZWx5KCFjcHVfYWN0aXZlKG5ld19jcHUpKSkKCQln
b3RvIG5vX3B1c2g7Cgppc19jcHVfYWxsb3dlZCgpIHdvdWxkIGFsc28gZG8sIGJ1dCBpdCBpcyBh
IHN0YXRpYyBpbmxpbmUgaW4gY29yZS5jOwplaXRoZXIgbW92ZSBpdCB0byBzY2hlZC5oIG9yIHVz
ZSB0aGUgY2hlY2sgYWJvdmUuCgpUaGUgY2hlY2sgYWJvdmUgYnVpbGRzIG9uIHRpcC9tYXN0ZXIg
d2l0aCB0aGUgc2VyaWVzIGFwcGxpZWQsIDAKd2FybmluZ3MuIDEwMCBob3RwbHVnIHJvdW5kcyB3
aXRoIDEwMHVzIHNsaWNlcyBvbiA0IHZDUFVzIGRpZCByZWFjaApmYWlyX3B1c2hfdGFzaygpOyBu
byB3YXJuaW5nIHdhcyBoaXQuIENvZGUgYXJndW1lbnQsIG5vdCBhIGNyYXNoCnJlcG9ydC4=
