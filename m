Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535423;
	b=u5gXJhyzPyLEwp3ABs6W+S+VBis5cTbAnehEevEq7Pw+2+x9H5/YF5rO5wqAIACnQTA9
	 M2Hz+xQpCbD3sTvKJSuPnEiabnJeLfPtFDVH722rkh9fDTkQ37FY60z1quN+ofc4GiDNK
	 dkTyk9R8yJqv9p79hrzGfGikVj3T8NY1PZJnCIXAtgi9+HbR2ay9n9hJy1ZmXbGbDEymO
	 mU9atjXLKXl7M65EbACFV73GQOKVxmLr8KlIW2tG01qyP8lQSjJIFxOOk5r4X1wi5npFa
	 iLG0BJ+xVDtU4TYSqQNXrQwIZ5U05UlqvzV0rXrmR7oPl0WIB86Ge2Rv/A4oWlEqttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
	b=lToyMfpx/cAy6I5uWhmN1KtG9EJwRzk0nq4nSn08Ufs6TP/cc51q7IDQhW6L+r2YOxmC
	 LelsmoAI6WdgydRW4KkBh3NlHer3Zlxzf/0p4ho2Bdl9V4yOI3QwT6AKUmrPt/iWDNuhm
	 E82i7ivEhuKQMQaUlkA2ezTiCGiAagST9fs8EKkl096tynrdC5N+ywacQoqWMLmOu8hgL
	 tUoDE7P0HgFWUiOnPeKFdQPKlqibouWg2R0Zxjf0+zstjswnktnI1QmT2mmuzhi/UeT9q
	 ffdbRvk6eoWGVl4zKPbKxBHa8hvrdF2moSQsEoAKAnCvhRKHhHXDN5XQmMK4LtnmCFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDBC606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 19:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDBC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1756939eec.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797535417; x=1798140217; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=NKkEjji5XjWqmxjgeEHOgtUOeRVDOgdt+oRz9kX0NO65FVrIigtRbukYDvWsprM+kP
         z+n+YJpxqPFPvYUB4MuxUmtRQJZ3gzGmGoRAcmqYSMB9Hu7Mnhrn+b+9WZdMT8vrlFaM
         6MrtEHl7901ggNWTSark4XYqef2yqQVz1felE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535417; x=1798140217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=sdtrVriZQBpkJ0YOsrGy6Onh1LmYabv3O4AntD52eZTAfJFcvFr34XB5XmVmdVjMNc
         jNCx6uqx9Z15MaL8WNx+3iWOQUIS2wRXa9sTTtPwl7mmqNqNcYXdHVK5aNCXfNa9lQNS
         STU+d9mHrSxSs2RJDeaN1vRknK0WecJEDtgV4WhnJkW8h6F+QVOe/gtS6JBplqJwcxKb
         8aiMJN1aJIkGSUE7ePD8s1IJB0M31QrXIObJF4Xmro4/Kah3QW4bTxcNtjJ4PMJFFSHy
         XYwbSHvmAOrJhdEcr2lJugp8bTC8LHl2r+tm3QADkDc6GCYI2swB4MoD1SBnQt8oUhmS
         OolQ==
X-Forwarded-Encrypted: i=1; AL+hErFB284k7hOIuod8G6gBvwnP8olu5/AXLAirQ6zvD77IA5sZS99ewhj+WMwoK0OmzyEuGDZjQOO8Xg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQGbSBWTrFl7G7jIg4sdrHjfOrnNzabFgjxwpWl/K9WbyY1kY5
	u0Td0NWqyoMnnBVf8TJ2mnv+HVtArHpZfFtqb9+/yV+gZMCIouP55jici4Gn2cVlbg==
X-Gm-Gg: AZFdTZd/+nEDAMQehJ2i+CrcbNayWqgwI3HwLs2/nlAkHr0qPKi8ck25AuJeckpXPbo
	PcjgzExwjX/c02w9hLqjSPi26Wf/0D+i1BNHxv6kXnhKp65jDDLgC5c1R24cxBgP39MHXjo/X6f
	G8QUW9/DJ9uOdWpFEA3HQAvo+fl2MxFUa8Iyd3VzBtd0IanfntHTnwy1PXVYGsB6OOTdhLvbT7E
	Whkg49yd+m8/7AadSBjRTHRLSCJxkJYw+BlGFTzVl3fQ3iDnkOIgwOvxkiOAxwN2tIjTAmBp299
	gMUtk3vnTcI4ggajVHeC/2NSeucNGKm9snG61Q7f/GmJSuMNMd2Sv2chAgRFxayupbYGDiCJ6M4
	W8GgJcTCixeIrG8Vxo6B+DXKIyo6oxLjaE6i/Shhp4Yu+VcCFxOp77pSzZgjAmZevO1UQU7Ub7l
	LUzBb8RZExriqJW4FGMWRpBsF2WbpENyjlXC0tx2sDsYGdnMhDUn2W76FTrD1zcwKff3jomUiDM
	VE5CbqXiOb96lsglTIhvYz8756dcI4g6ztl2Af8bixJosHRzCBor4L2PmjpxXapZt/dXMGSX+0z
	h79VRZwa6odBFFpZpsqxP7VY3O5alNz+VBSFcb6rvCOh+KuKeznXms/WpdBCtC81glT+W/2Ff4O
	MmA5kdDgCbPdQ1g==
X-Received: by 2002:a05:7300:a194:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a72668911mr3190995eec.30.1797535416767;
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:7cf1:48c7:e438:8765])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419c9fa2sm24222410eec.9.2026.12.17.11.23.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:23:34 -0800
From: Brian Norris <briannorris@chromium.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayQ2tl7VYXNDyyKu@google.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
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
In-Reply-To: <ayQyh-CFDAVJEjTz@black.igk.intel.com>

On Thu, Dec 17, 2026 at 08:05:43PM +0100, Heikki Krogerus wrote:
> On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote:
> > I think that i2c_dw_probe() should just leave the device's runtime PM
> > counter at 1 until the above is addressed properly.
> 
> I only started looking at this issue, so no answers yet, but git-blame
> gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> 
> I don't yet know if it has any effect to this issue, maybe not, but it
> changes the behaviour, and IMO should be just reverted.

Oh, definitely. It has no justification other than "straightfoward", and
it's obviously wrong about "no functional impact". It's also likely to
induce the very things Rafael is trying to reason about.

OTOH, Rafael also has a point, that it looks like this driver really
does not want to suspend here -- so it should hold a persistent (not
temporary / probe()-scoped) reference. Its state both pre-beec6b0a30da
and post-beec6b0a30da look very fragile.

Brian
