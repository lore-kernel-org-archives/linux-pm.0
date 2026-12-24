Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086847;
	b=KP9znR59dj2Hq8fY9sLEN8uCNgRJCOEUzvm5tz17HwyPyVRrXsXV8gMHeu+Yab4IDU3n
	 TKheSRN0VAteJaFEbUMkwOinfMHmCIC0Fk1p/DeX7Fce3EIjmA69QwF5ttTNlnXzf4QIa
	 R0kGS5k35fsyDZnL72inpB9Mwwh1Lvvu7FhnZg3EBtoF8DttcgYB8ZHqQyA3OTe2ZlO/M
	 Y4jGLER3kFDvTA4aLDbHLa7DmdQ3e8F9IpZMGm0GImdJl9ZWSaeH81/15QjBaJ0KLk9yP
	 2Trtm2sq1pPvd304MSymL69fn0ghqwZ2Afi5UPh0haoII9ppI6rT3NnyJkYOvp581PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
	b=sV9nNw89XxAPNtTJk5kLLtwULd0fD1NVLRFJ0+eM4HyYCChfxzRPKys7wZPPPsjqDIBh
	 Bcl/xr2XF5Ev3DFjLSC6JQu+i6DQSP4YLALiArY/NEm0ctAU6XNcHMriVh0IyrKhbo1Jp
	 5nvDm7GNtq2J0Qo+OYSHDMormv8hXZZCEI+llitcidZEr8ipE+9tuT7ejpc2GYsn6pKVo
	 P6N0jGTTUAZ6G6zlSv7kSPpb9aIHt2QXfnL5acNQIclB92bFs/6t0p28m4u2RBRQyVqzZ
	 +x9EtUpjvYsRoOY1T6HhYcZMcwFinZCgwaZlSviDiAYfuB7S4vUG89a7znOz3fReUYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFqpzabo;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0F7606A31F
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 04:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFqpzabo
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so3929324eec.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 20:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798086846; x=1798691646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
        b=nFqpzaboHEw/vvvuQtFoRHFseCHsIw4KSjWmTF/BLbe7A6jEnR6XwenPBaBpl3RD3u
         dWu7UN38RW0GZhs5mWzQR/0YvL23dcAfABOnvAvq8o3PSpPL8ITw9H+s5a2nZU6tsEBg
         Ms3McXfE1wbSNV6qHI4LvgvJjBzwYFfsc42o2EBQfCQM+5S0VHnPHaopOl5GWwOiUf9E
         FqzZdBk4n4T4qjpBjW9rpmP+2PnZ9Naqw92F7+x3t8cLXURIVkebq4PcXJ3G5VWUcxVL
         lQQ5/D3hIAAEl8KlRVDgr19yvdUiso2jE7qjXegU9E8Be2pkDgYC9ArVWfn6eBN/Py/V
         QHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086846; x=1798691646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
        b=AXzIeZJuE20PJwIpQN2oSgrWAK/PCtFvvEho93phFd9XubfaDNdelq0wiKq3W5hbNy
         imYj7/RKXmqkJR+vZqNnKMjedCV6TXfgFrHMo7zanpMtu8RQmAsj9MoKBRs8rv7i7ONM
         WvGG/KjynaJ6aFmx3yn0ocJ9tzbcLUDWd/5JI9zakC7dltoHuZ1fEvS9hlZTmKYD8pGc
         tJoryv2rr4Sxk7kD1GGxbuQ6097E7ePr97U3QKlb9Y6SRjaAZwT+LrNorNSuWly0OzGc
         k9WNOYIMuMUp6/ZengdX5EoE/+vZoWzJC0YsYVQkOs7Um07HRv8FsR4a/GLRkyhPgLdF
         VIIg==
X-Forwarded-Encrypted: i=1; AL+hErFdi6ylUFJoByJnc+QbX3C0h3Q0aPj3MpUmxapkMkQR4v8sIeXysKAowHRA7C798mwlG0A/CH0oqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEt9lJpEjKOLc1KPLq1mUzTv56ENUTsOp5MNT7hbIq+z2Qujer5
	JkONLHVINyZo3STEGMYKbCb1yTW49cH3c11CZOi9HRuhK3coxrReVl82
X-Gm-Gg: AZFdTZfWrH8pT50rsC2PSfJVOnzNONf6E3uDCp12ShFUqj/9YbugClwI1kha75upIBN
	RSlxT7VcgcK7sjf+jDkwLz4a2ezFtISIKXDBeoQy9l5KYJiNaASc9m9IOzIZgehvi2xLSS1JtYV
	sDfq+rV2Qn9NMRB9XYx+iDIbHtswF1QT4w7XU71z/rjRUpp6Zrwt5Y6dqORnmrybbdm34q76vY2
	4GVII+/dNJV+6nLE4ukJ/JPMMIsMmVwc+I/qPQAFaKQFVDNHk4KGORA6MrvIx2FxQCUES4RCvF4
	uNpx/8jKi3m26alGuOins3TC8ogbvHtPbFGGs6V/kFBWMOQuhXOAp5gBm7ol3mIs9IYoG7r2ttY
	iYlZlQlzM5yEa2fgVysi44/aNxJ8paFTzmhrczzSqApCOnfNUR1Asqpc5U+lUWeQHew54DogWm+
	2eJx6OJU3yG3Y9N/4cmt6yLcEizXzVrWYpmHwPBZ5mVoiUzgkl3SQXKXWpWuCv7sK82qEGYoHvM
	LHZxmARsrIVyVQPYBW9tESw8jgghGK8NsZHRF6fpISn+CO+7q6Y+aTYj8BPxizrFm2Nw1Zou/Rf
	0Xkkgwei9rusjhtKidYHMLWM4krnmNhqqcn6yp/v3BA=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr10676190eec.13.1798086845796;
        Wed, 23 Dec 2026 20:34:05 -0800 (PST)
Received: from jm-X870 ([2001:e60:112c:7e44:b0fd:d9d2:629:7d9e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm12649890eec.23.2026.12.23.20.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:34:05 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: Eric Chan <ericchancf@google.com>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <len.brown@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pin-yen Lin <treapking@chromium.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PM: sleep: core: Skip inactive links when clearing direct_complete
Date: Thu, 24 Dec 2026 13:34:00 +0900
Message-ID: <20261224043400.437432-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211152825.652122-1-ericchancf@google.com>
References: <20261211152825.652122-1-ericchancf@google.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I reproduced this on a Samsung Galaxy Book4 Edge (X1E80100) with a
v7.3-based kernel. Three unbound CoreSight devices were affected:
10048000.tmc, 1004f000.tmc and 10b06000.replicator.

Before the patch, I traced 10001000.ctcu and dummy-sink clearing
direct_complete after the suppliers had already disabled runtime PM.
The links were both dormant and marked SYNC_STATE_ONLY. Even with
pm_test=devices, disable_depth increased by one per cycle.

With this patch, I ran eight consecutive pm_test cycles (devices,
platform and processors). On all three devices, direct_complete
stayed set and disable_depth went from 1 to 2 and back to 1 every
time. The unbalanced pm_runtime_enable warnings are gone.

With pm_test=platform, I used kprobes to sample disable_depth at
function entry. All three devices showed the same values:

                         Before    After
  device_suspend            1        1
  device_suspend_late       2        2
  device_resume_early       3        2
  device_resume             2        2
  pm_runtime_unblock        2        1

These were suspend tests, not full suspend-to-RAM cycles.

Tested-by: Jaemyung Lee <jaemyung.lee@samsung.com>
