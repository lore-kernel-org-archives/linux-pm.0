Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363898;
	b=Lwbk6XJKJP32qnsUxrIM5M4G/0/mwny5nJ4DoOqQv4ZddL16vXl76kbNvdZR6xCjHQwc
	 ffnGuWlPAY3dwb597xTb9F2PIsvY0nyTuGXwxV0xqs03I4z5MAWgcOnNL9uGzo+KdOzSq
	 QPOiw0tc40HTgtPRdkBBN3Ih1CQ//IG/IS6aAaIUV/o1JdMEQDbvtvWrmSdc0IC047Nwr
	 N4+BMylqW5+poehPMbe5r7z/H+yZIQr6oqsWdAip54V2Dim2GSZkFifH1Gvb3q6kirNT1
	 952+v5AU7hnH0sAc3t2p348Z+aQrw3b4QYp09hxGDv9lgT6tT0f6rszjFxh0OfKhhSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=DSo+QhcWDCXHvD2/f7LLsZLpdjj+BodPwzB8KdszqyI=;
	b=naa6R7XnWBa+561/8Sog3/dSIcQ3NMTzbeXmMKvojrzisn+JIib2k9ktyxbXXLz+WduR
	 wXJxuvHkkFAP20d0qYi5cCzvZ4yyJ+9k3g4YYR9KtTW/bM/oC8Bvw+tZhjpoxYmnw+dTx
	 xHgvqPf/xClT2dnVTWnl4rOuAD9UjaDCawbLxLCpSJc7QuQ47kQbx3o/el6VA0YgzMJI+
	 mV3N7f+RDpzPMFJgOxOogeK9jhY4+4TFl9HxheGIp/woMZmxjAzDvlEyZhvj5Su8seU6B
	 RPZ1gjtYq0lYza7JOD/NxqhtbVBvjNngcUlNsnJmsXErDGt/05vRIpHV6HLBzhl8TQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cS7sjpGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187E7606A324;
	Tue, 15 Dec 2026 19:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cS7sjpGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B711F0156A;
	Tue, 15 Dec 2026 19:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363898;
	bh=DSo+QhcWDCXHvD2/f7LLsZLpdjj+BodPwzB8KdszqyI=;
	h=From:To:Cc:Subject:Date;
	b=cS7sjpGbEI7F9jUwT7yFzReqyo5J0n4daeqMuHobiJQJ8Urd5gB1hpcQMU92GpDyF
	 EO2DXwRIh6pXJc9x7Wrn/u/8BFygDxXlUZtPZkNnhc7FA4lvWjUngXKyamo6vwQ5mI
	 51GO7bRxUKMrv/HKuAhoHYfQZtRJlQkwLU5wv9SW4H3TGVsP9cnS4Lxy2vgwxbNbi0
	 6zccqfUNw+JQBqnI4E1gpRJ/PM54iir53XM6KSvPzLaBP9lE9MWhhLp6RbABFIker/
	 YCMq7N9vC8JIqQ94Wsj1YRtxtGZRttkm8Gt23lR0W70y9pujuZuCI7JHmE0mq6yvlG
	 OVL9eofOhWILA==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 00/14] ACPI: PM: Fixes and cleanups related to power resources
Date: Tue, 15 Dec 2026 20:29:20 +0100
Message-ID: <5127992.GXAFRqVoOG@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi All,

This series fixes several issues, mostly related to processing
malformed ACPI objects and handling other AML defects, and cleans up
some dusty pieces of the power resource handling code.

It was inspired by a problem in 6.12.y that resulted from backporting
an ACPI device enumeration fix that uncovered an ordering dependency
between wakeup initialization and power management initialization of
devices on some systems:

https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com/

and had to be reverted from 6.12.y.  That ordering dependency is
addressed by patch [06/14] in this series by postponing the adjustment
of unused wakeup power resources to a later point during device enumeration.

I employed an internal Sashiko instance to review some preliminary
versions of that patch for me and it did find a few issues and
dutifully reported a bunch of pre-existing problems that are mostly
addressed by patches [01-05/14].  Patch [03/14] is an opportunistic
simplification based on the first two fixes.

The rest of the series (patches [06-14/14]) consists of cleanups on top
the first 6 patches.

Please see patch changelogs for details.

Thanks!



