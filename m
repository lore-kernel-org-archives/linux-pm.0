Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460989;
	b=ITAKbBLYtTOfhRly6vnhvzzJfcO69jQWCYQvoPutDnt6TYDWOPj4TO68weSPsIkgXfw6
	 MWq1c7SODxgRjj1CQK9FdbojqJrUd7EWt9XXof7DuPYOOutsBOawZfsQwx+8QC51pQF92
	 vQiELzb0VnZ/HWw3LcstGV5j/HQEju0QinKXXDoHzOBdTQW44ayjiF8I5XliP1a7ABJsq
	 2hxg0WFo8WSzQ6MOB5rfwv+U9Zq0zarPYvwt04b3irH20DiUCiUL3SAGQtkaBrrS+LqSl
	 skR6SQ3zvZ0Ihdw3gt0xY7cgZLNWU0nNdVK7bGF3LZhq61+rwlW18B2xhwCXMp+4jWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/xXgyExm1dedJNSGxKE8JEMO1UVS5n7rVNFcFgnquYQ=;
	b=OFEl2sCGICuPVGIcwot4BW+yrSbTFuTXqZL0tgVsGRk3CxcAcUs7omUQjgCBApszQJSp
	 qDKHzSfP/mLa3mNlWqLgeXG/xuFlXIrRghe5rRjTMBsPmZEtEcuDI9+t09Sm8C6m1j4zz
	 1bSIkzpt90RjQddogSGrW3F/JxbXvxx7/us4nQq+xfnkaRoj8DOkrBd02ClE4M0aenZQO
	 kNw8MTnRVHUP8Oa5CdfFV9jRTRNDAo91QFHSVKrXVCI/VOPcPy744u/bbIJiw7JMWOwXB
	 pVCUpNt5vjtyxHIzB+CXvIchshQ0TVHhS7mgJuj6jqrWr+1bNHpi/cn+SrIupAw5ppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlRfXXkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6A1606A320;
	Wed, 16 Dec 2026 22:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlRfXXkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B9F1F00936;
	Wed, 16 Dec 2026 22:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460988;
	bh=/xXgyExm1dedJNSGxKE8JEMO1UVS5n7rVNFcFgnquYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KlRfXXkUXhZtMGT94HI6QidhGprpz3yZMU/NdG5ji0akOfJjn0ThpA9C7+WQR0LSR
	 hAopVRXgqPucr6pB5Q8mGTn61t0EydxNZeMbQco6S/ZeHNSbcKGPBAvvg+o0rgJAxR
	 au+ZUf1DSk8mQO/z22vo3F2IICqzUsyJpUHyfuP8nEXTENKzVsNdXTEorIwH4yNYCi
	 uskbRTdmyH5o0XqUBxTORC6gzw/LrPUH4sXeSdaahhl9pCUAWtVOPEKVS7FYvLoRQE
	 7UZOGH2jWQ85shvkv/tToNXG+EMpm9ydsUJUTIsDuMebIfiz6Zbv8XmOCoMfmAubcx
	 /oUfMocXpJdMg==
From: Danilo Krummrich <dakr@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	driver-core@lists.linux.dev,
	Geert Uytterhoeven <geert@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
Date: Wed, 16 Dec 2026 23:43:03 +0100
Message-ID: <20261216224303.3775581-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Patch-Reply: applied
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

On Wed,  9 Dec 2026 14:25:23 +0100, Ulf Hansson wrote:
> [PATCH 0/2] driver core: Fix a couple of bugs for sync_state

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[2/2] driver core: Fix use-after-free for devs in the deferred_sync list
      commit: 38069010dab4
[1/2] driver core: Fix race between sync_list flush and driver cleanup
      commit: f5cbf7b4fdcb

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
