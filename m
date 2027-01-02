Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875339;
	b=me2cOd+TwB6W/emLHoj8jAWUJE2+Qq1GTQBUjzSaj+qXrwQ0nQZuj/AgVfLJH6i7JOGR
	 HkLaKzOmpa4rIqxdiRrgQgZnFYlhU47n3/jvC5tMziDJ17ZsPdbqTtOqR/Pgv1AMvNq2R
	 R2F7GLR87Z+zXiJ6YRoPH0NUvHg+zmtKEFu4KhWI0em7ecvGzPpg5k15VvlFe+6NqokV0
	 pxb4V1zVkuJKJ8EECCiOtTXpC6OFUnmuPnrzYybQKwNKBp6L6Bh1md3SM8arSh21d6GM2
	 1zEHRkm6pFNceiYWjN6XzhTFGStvRKX38OwWfyHS7F5SJKDmk0v4C9edCkP4IxWgy6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
	b=5gDy/ap3MpZip0D+2xu1u1GwE4ErQSiKVqsNCjMA7RBrTimVYd0iAsN2ZluS9/wyXqKN
	 7SPbHGztwgdmBtlryuls5qtl6BiJt7HiRxquSCUq11M/FdZDWJNU7BcJ8GCD7VMSDazoP
	 eNmaa6FQd5xSvQJ7/CYSPTOZt6JM5Q9SCR1glz2ut//2/7ofH42I2cKaS6pt8T243u+DR
	 wfUFxV57OzDaRGwskKLXwGLj1njcLOQvONf2oxqrS/V78b1/oqkQkwGt9LTQEKiBYXmke
	 bXNAz+XpmNwGNwzwwmEMs2KMHp5WJNMQP4KYO117i17Ffh9FXPZSMNcGfm0NKFmUdig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SOTSoHSK;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28A8606A685
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28A8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SOTSoHSK
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so423848eec.1
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 23:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875338; x=1799480138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=SOTSoHSKbe2+O4v3TeJHWjS/mxffEqnlqjIj7bYntCJ06dRE5OcnSdOiBCOH2WqkrF
         RYrdwR90/umru4Y8jMird4QcwA8qxysJZ7wAO8qJowR3s5UNvImxRAJ4+Wnsne8OOKCD
         ZbX0Dho1lS7Jjzy0GUXFbyJd6jXA9jVxIEbLJkv5PuyVHVNa6ogelG/Nh/Jp38ak4Q8g
         6XDOLBGWHykjn2iYmA8C3xAfuoHbBIDSSjRvRNtvBBDFWu1EO9BvzvmzkanXlQyrUM1P
         RbnJWz1fMUGryQYf9b96u+ts2mETq/JSqJoFp/EKdY2EzLrmSL3LTLpqeceyaZf7IuEr
         Ee+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875338; x=1799480138;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH+cx2A6hkf+FvljbHRYwGbf4EbnetDi3YlKWR44FMk=;
        b=nC7Kah96R36n01tczVxcITks8uKuD7gWxLZZ9FY2HL53npyR/y5Y+L8qe9VApK903N
         8JehnXQDqQvUmf/aB1a1W3aQmcF4ZhyP3PWd3zfeFo9aF+C+UgWbsUIQh+0SRODWFDKt
         Aqps21ifV0EPALrj+T6nynz4vXq80+VeIGW69hWNEWa/yZFHG3bH3pFrOA/SNKLNjZSR
         8qE96nMGSDpEMyLcvA524EEEzxvJoJcZYbdi5IV1l8xQzFhBGSRYtt8ndIbqvQ7Bh8BD
         BmOB1DSNRG3mPu6P525wtrcxaSRbZeTkO7/VGOlAyWPp33jLdbk+ipn+kAt/yvH4cYOu
         yQSQ==
X-Forwarded-Encrypted: i=1; AL+hErEk0m6HYGRb6SlYN8N4yzY6DpzlNgyqMlwPFca4GlKq/tBFj+0/CjM4R4QbrMFCw3LvCpgWo+bLgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuud2cwp4Di6ixX7rN1giUzcY4paUtBOH7x48liW61Ic5JKwV7
	/PmP3IKnu/F+AEJ4EnNVY30CvwQcPWelnPnup8PrIY8v/7us2FiveKfzlgA7BZX2CMA9Q2P2FSr
	hfaVx5XibMw==
X-Gm-Gg: AZFdTZc9nvgj+k0M7HdYJrF/kHjmigFJuGc0ftJBjLCeTNFgyDpy8aAzDJmh8W8ssZl
	rn3n/2/+M7UaSbsP2wxbVJ1uTEDNIK0IAVYkZtF2tPhqw7A32f0S1t3BFW19ANBDGjTg8Irmoow
	cG0onApH3gRop7cXx4FJkgbWVYCqT0grSK1u/kcDpNdetejL7/PNcLYaJHP2BDgWMiEYjcua2rK
	0IaqzjooPmzI/TPwzL+jZtUIZ1isaFIpmjkn0z6grxi+GgC4dDn4x8GJjRhUIZlF94zA1F2V9AF
	D2h3dbwcnJRVYAvfw1r83Af7rZPYYRS1NGE/Kf+if1007WZlnNFs/oRj+Xp8BhAmf8q1epxU57D
	PI5u49O8zB/gBMeLZbJXxNDCkYj752A6ixrsH0B/sojtSimgEN55aPnWCRd+mbjbdink5VeJOuE
	DJDJ1t/cIdPI/YaYD+13cij1BU+pNLkq0veh6UrKYdpIUSHYeGO1vcPXa/IWEoQVm4WaVvoFAhO
	VTwQu69YZF9XOXKX0JuNHqGTZ1+IpQrqqTID7kCJvLeRYR/cMMamPisnLFvP83ynpW+2d7vkAo1
	GLzbOPZ/x0Tx8Nz1Bdoy/y2fv3/AuHuuvAa80YegekXmNAWiHKwpEu8yBeUHF0GOETQgmHKr5F+
	j7QEPbE/AiIQY4encBytM26LOnd8RrlqKYGOzm827Vy1VJCZDrtqbZlkd1LzoSWwcX7IQePTUJ7
	yhGqMKGUoNYd2AJeIa
X-Received: by 2002:a05:7300:3b1a:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38d7240d562mr18586503eec.3.1798875337842;
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:37 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] powerpc/64s: No KFENCE reports from creating a hibernation image
Date: Sat,  2 Jan 2027 18:35:24 +1100
Message-ID: <20270102073526.32191-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With KFENCE enabled, creating a hibernation image on 64-bit Book3S gives
a KFENCE report for every protected page of the pool: about 290 for one
image in QEMU, and 488 on a POWER9 machine. The snapshot asks
kernel_page_present() before it reads a page, and on powerpc that is a
stub which says yes.

Patch 1 lets an architecture provide kernel_page_present() without
selecting ARCH_HAS_SET_DIRECT_MAP, which brings in more than the answer
to that question. It touches include/linux/set_memory.h and a comment
in kernel/power/snapshot.c, and changes nothing for an architecture
that does not use it.

Patch 2 provides the function on 64-bit Book3S, from the kernel page
table under radix and from the slot array that KFENCE keeps under hash.

An earlier version of this that I had prepared, and not posted, selected
ARCH_HAS_SET_DIRECT_MAP for powerpc instead. This is the smaller change.
If the hook in patch 1 is not wanted, the message of patch 2 names the
alternative I can see.

It is on powerpc/next at 18aa406c518c and applies without anything
else. The tests were made on top of

  [PATCH 0/6] powerpc/swsusp: Resume from hibernation in a radix pseries guest
  20261222230445.35663-1-8@tle.id.au

and of PowerNV hibernation patches that are not posted yet, because
that is where I can hibernate a machine. The message of patch 2 has the
numbers.

Trung Lê (2):
  mm: Let an architecture provide kernel_page_present() on its own
  powerpc/64s: Tell the hibernation snapshot which pages KFENCE has
    unmapped

 arch/powerpc/include/asm/set_memory.h |  9 +++++++++
 arch/powerpc/mm/book3s64/hash_utils.c | 24 ++++++++++++++++++++++++
 arch/powerpc/mm/mmu_decl.h            |  1 +
 arch/powerpc/mm/pageattr.c            | 20 ++++++++++++++++++++
 include/linux/set_memory.h            |  9 +++++++++
 kernel/power/snapshot.c               |  6 +++---
 6 files changed, 66 insertions(+), 3 deletions(-)

-- 
2.98.0

